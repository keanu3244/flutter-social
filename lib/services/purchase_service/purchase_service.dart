import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
//import for SkuDetailsWrapper
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
//import for GooglePlayProductDetails
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:uuid/uuid.dart';

import '../../core/error/app_exceptions.dart';
import '../../core/http/request/client.dart';
import '../../core/http/request/pay.dart';
import '../../core/logger/app_logger.dart';
import '../../core/utils/toast_util.dart';
import '../../data/models/pay_models.dart';
import '../event_bus_service.dart';
import '../events/payment_events.dart';
import 'recharge_order_cache.dart';

enum RechargeStatus {
  paySuccess(0),
  paymentCancelled(1),
  paymentfailure(2),
  orderCreatedFailure(3),
  systemPurchaseFailure(4),
  receiptCannotBeObtained(5),
  productInformationAcquisitionFailed(6),
  orderVerificationFailed(7),
  unknownException(-1);

  final int value;
  const RechargeStatus(this.value);
}

class PurchaseResult {
  final RechargeStatus status;
  final String? orderId;

  const PurchaseResult({required this.status, this.orderId});

  bool get isSuccess => status == RechargeStatus.paySuccess;
}

class PurchaseService extends GetxService with RechargeOrderCache {
  static PurchaseService get to => Get.isRegistered<PurchaseService>()
      ? Get.find()
      : Get.put(PurchaseService());

  CreateOrderResponse? _rechargeCacheOrder;
  bool isRestore = false;
  int? _goodsCode;
  Completer<PurchaseResult>? _pendingPurchase;
  final Set<String> _processedPurchaseIds = <String>{};

  /// 充值成功回调函数
  Function? rechargeSuccessCallback;

  /// 充值状态回调
  Function(RechargeStatus status, String? orderId)? rechargeStatusCallback;

  void _emitRechargeStatus(RechargeStatus status, String? orderId) {
    final completer = _pendingPurchase;
    if (completer != null && !completer.isCompleted) {
      completer.complete(PurchaseResult(status: status, orderId: orderId));
      _pendingPurchase = null;
    }
    rechargeStatusCallback?.call(status, orderId);
  }

  /// 充值订单创建
  Future<bool> _rechargeCreate(int goodsCode, String paySource) async {
    try {
      appLogger.logger.i('[IAP] 开始创建订单 goodsCode=$goodsCode source=$paySource');
      _createOrderLog(result: 'success');

      // 订单创建开始时间时间戳
      int startTime = DateTime.now().millisecondsSinceEpoch;
      // 订单创建结束时间时间戳
      int endTime = 0;
      var res = await PayRequest.createOrder(
        chargeId: goodsCode,
        mannerId: Platform.isIOS ? PaymentManner.apple : PaymentManner.google,
        fBackU: '',
        fFailU: '',
      );
      endTime = DateTime.now().millisecondsSinceEpoch;
      // 计算订单创建耗时
      _createOrderDurationTime = endTime - startTime;
      _createOrderRespLog(result: "success");
      _rechargeCacheOrder = res;
      addCacheOrder(res);
      appLogger.logger.i(
        '[IAP] 创建订单成功 orderId=${res.orderId} product=${res.productId}',
      );
      return true;
    } on ServerException catch (e) {
      appLogger.logger.w(
        '[IAP] 创建订单失败 goodsCode=$goodsCode code=${e.statusCode} msg=${e.message}',
      );
      SmartDialog.dismiss(status: SmartStatus.loading);
      ToastUtil.show(e.message);
      _createOrderRespLog(
        result: "error ${e.message}",
        resultCode: e.statusCode ?? -1,
      );
      return false;
    }
  }

  /// 加载待售产品
  Future<List<ProductDetails>?> _queryProductDetails(Set<String> kIds) async {
    try {
      appLogger.logger.i('[IAP] 查询商品信息 ids=$kIds');
      // kIds <String>{'product1', 'product2'};
      final ProductDetailsResponse response = await InAppPurchase.instance
          .queryProductDetails(kIds);
      if (response.notFoundIDs.isNotEmpty) {
        // Handle the error.
        appLogger.logger.w('[IAP] 商品信息缺失 notFound=${response.notFoundIDs}');
        return null;
      }
      appLogger.logger.i(
        '[IAP] 查询商品成功 count=${response.productDetails.length}',
      );
      return response.productDetails;
    } catch (e) {
      appLogger.logger.e('[IAP] 查询商品异常 ids=$kIds error=$e');
      return null;
    }
  }

  /// 发起购买
  Future<PurchaseResult> launchPay(int goodsCode, String paySource) async {
    if (_pendingPurchase != null && !_pendingPurchase!.isCompleted) {
      return _pendingPurchase!.future;
    }

    _goodsCode = goodsCode;
    appLogger.logger.i('[IAP] 发起支付 goodsCode=$goodsCode source=$paySource');
    _uuid = const Uuid().v4();
    SmartDialog.showLoading();

    final completer = Completer<PurchaseResult>();
    _pendingPurchase = completer;

    final bool rechargeCreateResult = await _rechargeCreate(
      goodsCode,
      paySource,
    );
    if (!rechargeCreateResult) {
      _emitRechargeStatus(
        RechargeStatus.orderCreatedFailure,
        _rechargeCacheOrder?.orderId,
      );
      return completer.future;
    }

    final List<ProductDetails>? productDetails = await _queryProductDetails({
      _rechargeCacheOrder?.productId ?? "",
    });
    if (productDetails == null || productDetails.isEmpty) {
      SmartDialog.dismiss(status: SmartStatus.loading);
      removeCacheOrderItem(_rechargeCacheOrder?.productId ?? "");
      _emitRechargeStatus(
        RechargeStatus.productInformationAcquisitionFailed,
        _rechargeCacheOrder?.orderId,
      );
      return completer.future;
    }

    final ProductDetails productDetail = productDetails[0];
    PurchaseParam purchaseParam = PurchaseParam(productDetails: productDetail);
    if (Platform.isAndroid) {
      purchaseParam = PurchaseParam(
        productDetails: productDetail,
        applicationUserName: _rechargeCacheOrder?.orderId,
      );
    }
    try {
      bool result;
      _launchPayLog();
      if (Platform.isAndroid) {
        result = await InAppPurchase.instance.buyNonConsumable(
          purchaseParam: purchaseParam,
        );
      } else {
        result = await InAppPurchase.instance.buyConsumable(
          purchaseParam: purchaseParam,
        );
      }
      if (!result) {
        SmartDialog.dismiss(status: SmartStatus.loading);
        removeCacheOrderItem(_rechargeCacheOrder?.productId ?? "");
        _launchPayRespLog(result: "error", resultCode: 1);
        appLogger.logger.w(
          '[IAP] 系统拉起支付失败 order=${_rechargeCacheOrder?.orderId}',
        );
        _emitRechargeStatus(
          RechargeStatus.systemPurchaseFailure,
          _rechargeCacheOrder?.orderId,
        );
      }
    } on PlatformException catch (e) {
      SmartDialog.dismiss(status: SmartStatus.loading);
      _launchPayRespLog(result: "error ${e.code}", resultCode: 1);
      if (Platform.isIOS && e.code == 'storekit_duplicate_product_object') {
        final String? orderId = _rechargeCacheOrder?.orderId;
        removeCacheOrderItem(_rechargeCacheOrder?.productId ?? "");
        _rechargeCacheOrder = null;
        isRestore = true;
        _uuid ??= const Uuid().v4();
        await _reviewOrderLog();
        await InAppPurchase.instance.restorePurchases();
        appLogger.logger.w('[IAP] 检测到未完成订单，触发 restorePurchases order=$orderId');
        _emitRechargeStatus(RechargeStatus.orderVerificationFailed, orderId);
      } else {
        appLogger.logger.e('[IAP] 平台异常 code=${e.code} message=${e.message}');
        _emitRechargeStatus(
          RechargeStatus.unknownException,
          _rechargeCacheOrder?.orderId,
        );
      }
    } catch (e) {
      SmartDialog.dismiss(status: SmartStatus.loading);
      _launchPayRespLog(result: "error ${e.toString()}", resultCode: 1);
      appLogger.logger.e('[IAP] 调起支付异常 error=$e');
      _emitRechargeStatus(
        RechargeStatus.unknownException,
        _rechargeCacheOrder?.orderId,
      );
    }

    return completer.future;
  }

  Future<void> _verifyBuy(
    PurchaseDetails purchaseDetails, {
    required String orderNo,
    String? payload,
    String? transactionId,
    String? type,
    String? purchaseData,
    String? signature,
  }) async {
    OrderStatus? result;
    bool isVerifySuccess = true;

    try {
      if (Platform.isIOS) {
        if (orderNo.isEmpty) {
          isVerifySuccess = false;
          await _verifyOrderRespLog(
            result: "error missing orderNo",
            resultCode: -1,
          );
        } else {
          if (payload == null || payload.isEmpty) {
            isVerifySuccess = false;
            await _verifyOrderRespLog(
              result: "error missing payload",
              resultCode: -1,
            );
            appLogger.logger.w('[IAP] 校验失败缺少票据 order=$orderNo');
          } else {
            try {
              final String receiptVersion =
                  purchaseDetails is SK2PurchaseDetails ? 'v2' : 'v1';
              await PayRequest.appleClientNotice(
                orderId: orderNo,
                receiptData: payload,
                receiptVersion: receiptVersion,
                transactionId: purchaseDetails.purchaseID,
              );
              appLogger.logger.i('[IAP] 已上报票据 order=$orderNo');
            } on ServerException catch (e) {
              isVerifySuccess = false;
              await _verifyOrderRespLog(
                result: "notice error ${e.message}",
                resultCode: e.statusCode ?? -1,
              );
              appLogger.logger.w(
                '[IAP] 上报票据失败 order=$orderNo code=${e.statusCode} msg=${e.message}',
              );
            } catch (e) {
              isVerifySuccess = false;
              await _verifyOrderRespLog(
                result: "notice error ${e.toString()}",
                resultCode: -1,
              );
              appLogger.logger.e('[IAP] 上报票据异常 order=$orderNo error=$e');
            }
          }
          if (isVerifySuccess) {
            final res = await PayRequest.getOrderStatus(orderId: orderNo);
            result = res.status;
            // 根据订单状态更新校验结果：仅已支付视为成功
            isVerifySuccess = res.status == OrderStatus.paid;
            await _verifyOrderRespLog(
              result: isVerifySuccess
                  ? "success"
                  : "status:${result?.value ?? -1}",
              resultCode: result?.value ?? -1,
            );
            SmartDialog.dismiss(status: SmartStatus.loading);
            _emitRechargeStatus(
              res.status == OrderStatus.paid
                  ? RechargeStatus.paySuccess
                  : RechargeStatus.orderVerificationFailed,
              _rechargeCacheOrder?.orderId ?? orderNo,
            );
            appLogger.logger.i(
              '[IAP] 服务端验证结果 order=$orderNo status=${result?.value}',
            );
          }
        }
      } else {
        // Android（Google Play）内购票据上报
        // 优先使用缓存订单中的 orderId 作为服务端订单号
        final String serverOrderId = _rechargeCacheOrder?.orderId ?? orderNo;

        if (serverOrderId.isEmpty) {
          isVerifySuccess = false;
          await _verifyOrderRespLog(
            result: "error missing orderId",
            resultCode: -1,
          );
          appLogger.logger.w('[IAP] Google 校验失败缺少 orderId');
        } else if (purchaseData == null ||
            purchaseData.isEmpty ||
            signature == null ||
            signature.isEmpty) {
          isVerifySuccess = false;
          await _verifyOrderRespLog(
            result: "error missing purchaseData or signature",
            resultCode: -1,
          );
          appLogger.logger.w(
            '[IAP] Google 校验失败缺少票据或签名 order=$serverOrderId',
          );
        } else {
          try {
            await PayRequest.googlePlayClientNotice(
              orderId: serverOrderId,
              mannerId: PaymentManner.google,
              inAppPurchaseData: purchaseData,
              inAppPurchaseSignature: signature,
            );
            appLogger.logger.i('[IAP] 已上报 Google 票据 order=$serverOrderId');

            // 上报成功后，再调用一次 getOrderStatus 做二次确认
            if (isVerifySuccess) {
              final res =
                  await PayRequest.getOrderStatus(orderId: serverOrderId);
              result = res.status;
              // 根据订单状态更新校验结果：仅已支付视为成功
              isVerifySuccess = res.status == OrderStatus.paid;
              await _verifyOrderRespLog(
                result: isVerifySuccess
                    ? "success"
                    : "status:${result?.value ?? -1}",
                resultCode: result?.value ?? -1,
              );
              SmartDialog.dismiss(status: SmartStatus.loading);
              _emitRechargeStatus(
                res.status == OrderStatus.paid
                    ? RechargeStatus.paySuccess
                    : RechargeStatus.orderVerificationFailed,
                _rechargeCacheOrder?.orderId ?? serverOrderId,
              );
              appLogger.logger.i(
                '[IAP] Google 服务端验证结果 order=$serverOrderId status=${result?.value}',
              );
            }
          } on ServerException catch (e) {
            isVerifySuccess = false;
            await _verifyOrderRespLog(
              result: "notice error ${e.message}",
              resultCode: e.statusCode ?? -1,
            );
            appLogger.logger.w(
              '[IAP] 上报 Google 票据失败 order=$serverOrderId code=${e.statusCode} msg=${e.message}',
            );
          } catch (e) {
            isVerifySuccess = false;
            await _verifyOrderRespLog(
              result: "notice error ${e.toString()}",
              resultCode: -1,
            );
            appLogger.logger.e(
              '[IAP] 上报 Google 票据异常 order=$serverOrderId error=$e',
            );
          }
        }
      }
    } on ServerException catch (e) {
      await _verifyOrderRespLog(
        result: "error ${e.message}",
        resultCode: e.statusCode ?? -1,
      );
      SmartDialog.dismiss(status: SmartStatus.loading);
      _emitRechargeStatus(
        RechargeStatus.orderVerificationFailed,
        _rechargeCacheOrder?.orderId ?? orderNo,
      );
      if (purchaseDetails.pendingCompletePurchase) {
        await InAppPurchase.instance.completePurchase(purchaseDetails);
      }
      return;
    } catch (e) {
      await _verifyOrderRespLog(result: "error ${e.toString()}", resultCode: 1);
      SmartDialog.dismiss(status: SmartStatus.loading);
      _emitRechargeStatus(
        RechargeStatus.unknownException,
        _rechargeCacheOrder?.orderId ?? orderNo,
      );
      if (purchaseDetails.pendingCompletePurchase) {
        await InAppPurchase.instance.completePurchase(purchaseDetails);
      }
      return;
    }

    if (!isVerifySuccess) {
      SmartDialog.dismiss(status: SmartStatus.loading);
      _emitRechargeStatus(
        RechargeStatus.orderVerificationFailed,
        _rechargeCacheOrder?.orderId ?? orderNo,
      );
      if (purchaseDetails.pendingCompletePurchase) {
        await InAppPurchase.instance.completePurchase(purchaseDetails);
      }
      return;
    }

    try {
      _consumeOrderLog();
      if (Platform.isAndroid) {
        final InAppPurchaseAndroidPlatformAddition androidAddition =
            InAppPurchase.instance
                .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>();
        BillingResultWrapper billingResultWrapper = await androidAddition
            .consumePurchase(purchaseDetails);
        bool isSuccess =
            billingResultWrapper.responseCode == BillingResponse.ok;
        await _consumeOrderRespLog(
          result: isSuccess
              ? "success"
              : billingResultWrapper.responseCode.toString(),
        );
        _purchaseResult(purchaseDetails, isSuccess);
        if (purchaseDetails.pendingCompletePurchase) {
          await InAppPurchase.instance.completePurchase(purchaseDetails);
        }
      } else if (purchaseDetails.pendingCompletePurchase) {
        _purchaseResult(purchaseDetails, true);
        await InAppPurchase.instance.completePurchase(purchaseDetails);
        await _consumeOrderRespLog(result: "success");
      }
    } catch (e) {
      await _consumeOrderRespLog(
        result: "consume fail:${e.toString()}",
        resultCode: 1,
      );
    }
  }

  /// 购买结果
  Future<void> _purchaseResult(
    PurchaseDetails purchaseDetails,
    bool success,
  ) async {
    final String? orderId = _rechargeCacheOrder?.orderId;
    final String productId = purchaseDetails.productID;
    if (success) {
      _emitRechargeStatus(RechargeStatus.paySuccess, orderId);
      removeCacheOrderItem(productId);
      SmartDialog.dismiss(status: SmartStatus.loading);
       // 派发全局内购支付成功事件，便于 UserService 等统一刷新用户信息与钱包
      EventBusService.to.fire<IapPaymentSuccessEvent>(
        IapPaymentSuccessEvent(
          orderId: orderId,
          goodsCode: _goodsCode,
        ),
      );
      rechargeSuccessCallback?.call();
    } else {
      SmartDialog.dismiss(status: SmartStatus.loading);
      _emitRechargeStatus(RechargeStatus.paymentfailure, orderId);
      removeCacheOrderItem(productId);
    }
    _rechargeCacheOrder = null;
    _goodsCode = null;
  }

  /// 验证支付
  Future<void> _verifyPurchase(PurchaseDetails purchaseDetails) async {
    CreateOrderResponse? currentOrder = _rechargeCacheOrder;
    currentOrder ??= await getPayOrderCacheByGoodsCode(
      purchaseDetails.productID,
    );
    if (currentOrder != null && _rechargeCacheOrder == null) {
      _rechargeCacheOrder = currentOrder;
    }

    try {
      if (currentOrder == null) {
        SmartDialog.dismiss(status: SmartStatus.loading);
        _emitRechargeStatus(
          RechargeStatus.orderVerificationFailed,
          purchaseDetails.purchaseID,
        );
        removeCacheOrderItem(purchaseDetails.productID);
        _rechargeCacheOrder = null;
        _goodsCode = null;
        if (purchaseDetails.pendingCompletePurchase) {
          await InAppPurchase.instance.completePurchase(purchaseDetails);
        }
        return;
      }

      _verifyOrderLog();
      if (purchaseDetails is AppStorePurchaseDetails) {
        await _verifyBuy(
          purchaseDetails,
          orderNo: currentOrder.orderId ?? "",
          payload: purchaseDetails
              .verificationData
              .serverVerificationData, // 支付有效载荷 ,苹果返回的购买凭证
          transactionId: purchaseDetails.purchaseID, // 内购交易号 苹果返回的交易流水号
          type: "1", // 苹果默认 1
        );
        appLogger.logger.d(
          '[IAP] 收到 AppStorePurchaseDetails product=${purchaseDetails.productID}',
        );
      } else if (purchaseDetails is SK2PurchaseDetails) {
        await _verifyBuy(
          purchaseDetails,
          orderNo: currentOrder.orderId ?? "",
          payload: purchaseDetails.verificationData.serverVerificationData,
          transactionId: purchaseDetails.purchaseID,
          type: "1",
        );
        appLogger.logger.d(
          '[IAP] 收到 SK2PurchaseDetails product=${purchaseDetails.productID}',
        );
      } else if (purchaseDetails is GooglePlayPurchaseDetails) {
        await _verifyBuy(
          purchaseDetails,
          orderNo:
              purchaseDetails.billingClientPurchase.obfuscatedAccountId ?? "",
          purchaseData: purchaseDetails.billingClientPurchase.originalJson,
          signature: purchaseDetails.billingClientPurchase.signature,
        );
        appLogger.logger.d(
          '[IAP] 收到 GooglePlay 订单 product=${purchaseDetails.productID}',
        );
      }
    } catch (e) {
      SmartDialog.dismiss(status: SmartStatus.loading);
      _emitRechargeStatus(
        RechargeStatus.unknownException,
        _rechargeCacheOrder?.orderId,
      );
      removeCacheOrderItem(purchaseDetails.productID);
      _rechargeCacheOrder = null;
      _goodsCode = null;
      if (purchaseDetails.pendingCompletePurchase) {
        await InAppPurchase.instance.completePurchase(purchaseDetails);
      }
      appLogger.logger.e(
        '[IAP] 验证流程异常 product=${purchaseDetails.productID} error=$e',
      );
    }
  }

  Future<void> _listenToPurchaseUpdated(
    List<PurchaseDetails> purchaseDetailsList,
  ) async {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      final String? purchaseId = purchaseDetails.purchaseID;
      final bool alreadyProcessed =
          purchaseId != null &&
          _processedPurchaseIds.contains(purchaseId) &&
          purchaseDetails.status != PurchaseStatus.pending;

      if (purchaseDetails.status == PurchaseStatus.pending) {
        if (!isRestore) {
          SmartDialog.showLoading();
        }
        continue;
      }

      if (alreadyProcessed) {
        if (purchaseDetails.pendingCompletePurchase) {
          await InAppPurchase.instance.completePurchase(purchaseDetails);
        }
        continue;
      }

      if (purchaseDetails.status == PurchaseStatus.error) {
        _emitRechargeStatus(
          RechargeStatus.paymentfailure,
          _rechargeCacheOrder?.orderId,
        );
        removeCacheOrderItem(purchaseDetails.productID);
        if (purchaseDetails.pendingCompletePurchase) {
          _consumeOrderLog();
          await InAppPurchase.instance.completePurchase(purchaseDetails);
        }
        SmartDialog.dismiss(status: SmartStatus.loading);
        _launchPayRespLog(result: "error", resultCode: 1);
      } else if (purchaseDetails.status == PurchaseStatus.purchased ||
          purchaseDetails.status == PurchaseStatus.restored) {
        if (_rechargeCacheOrder == null ||
            _rechargeCacheOrder?.productId != purchaseDetails.productID) {
          _rechargeCacheOrder = await getPayOrderCacheByGoodsCode(
            purchaseDetails.productID,
          );
        }
        if (isRestore) {
          _reviewOrderRespLog();
        }
        _launchPayRespLog();
        // 验证支付
        await _verifyPurchase(purchaseDetails);
      } else if (purchaseDetails.status == PurchaseStatus.canceled) {
        _emitRechargeStatus(
          RechargeStatus.paymentCancelled,
          _rechargeCacheOrder?.orderId,
        );
        removeCacheOrderItem(purchaseDetails.productID);
        _launchPayRespLog(result: "canceled", resultCode: 1);
        if (purchaseDetails.pendingCompletePurchase) {
          _consumeOrderLog();
          await InAppPurchase.instance.completePurchase(purchaseDetails);
        }
        SmartDialog.dismiss(status: SmartStatus.loading);
      }
      if (purchaseId != null) {
        _processedPurchaseIds.add(purchaseId);
      }
    }
  }

  Future<CreateOrderResponse?> getPayOrderCacheByGoodsCode(
    String goodsCode,
  ) async {
    CreateOrderResponse? rechargeOrder;
    if (orderCacheList.isNotEmpty) {
      for (final CreateOrderResponse item in orderCacheList) {
        if (item.productId == goodsCode) {
          rechargeOrder = item;
          break;
        }
      }
    }
    return rechargeOrder;
  }

  /// 打点
  /// 支付流程的唯一标识，一个支付流程uuid相同 每次支付的时候重新生成
  String? _uuid;

  String? get getCurrentUuid => _uuid;

  // 创建订单创建耗时(时间戳)
  int? _createOrderDurationTime;

  /// 创建订单前-打点
  Future<void> _createOrderLog({
    String result = "success",
    int resultCode = 0,
  }) async {
    if (_goodsCode == null) return;
    ClientRequest.sendLog({
      "title": "创建订单前打点",
      "time": DateTime.now().toIso8601String(),
      "result": result,
      "resultCode": resultCode,
      "goodsCode": _goodsCode,
      "rechargeCacheOrder": _rechargeCacheOrder,
      "_uuid": _uuid,
    });
  }

  /// 创建订单结果回调-打点
  Future<void> _createOrderRespLog({
    required String result,
    int resultCode = 0,
  }) async {
    if (_goodsCode == null || _rechargeCacheOrder == null) return;
    ClientRequest.sendLog({
      "title": "创建订单结果回调打点",
      "time": DateTime.now().toIso8601String(),
      "result": result,
      "resultCode": resultCode,
      "goodsCode": _goodsCode,
      "rechargeCacheOrder": _rechargeCacheOrder,
      "_uuid": _uuid,
      "durationMs": _createOrderDurationTime,
    });
  }

  /// 验证订单前-打点
  Future<void> _verifyOrderLog({
    String result = "success",
    int resultCode = 0,
  }) async {
    ClientRequest.sendLog({
      "title": "验证订单前打点",
      "time": DateTime.now().toIso8601String(),
      "result": result,
      "resultCode": resultCode,
      "goodsCode": _goodsCode,
      "rechargeCacheOrder": _rechargeCacheOrder,
      "_uuid": _uuid,
    });
  }

  /// 验证订单结果-打点
  Future<void> _verifyOrderRespLog({
    String result = "success",
    int resultCode = 0,
  }) async {
    ClientRequest.sendLog({
      "title": "调起支付-调起相应支付前打点",
      "time": DateTime.now().toIso8601String(),
      "result": result,
      "resultCode": resultCode,
      "goodsCode": _goodsCode,
      "rechargeCacheOrder": _rechargeCacheOrder,
      "_uuid": _uuid,
    });
  }

  /// 调起支付-调起相应支付前打点
  Future<void> _launchPayLog({
    String result = "success",
    int resultCode = 0,
  }) async {
    ClientRequest.sendLog({
      "title": "调起支付-调起相应支付后打点",
      "time": DateTime.now().toIso8601String(),
      "result": result,
      "resultCode": resultCode,
      "goodsCode": _goodsCode,
      "rechargeCacheOrder": _rechargeCacheOrder,
      "_uuid": _uuid,
    });
  }

  /// 支付结果回调-打点
  Future<void> _launchPayRespLog({
    String result = "success",
    int resultCode = 0,
  }) async {
    ClientRequest.sendLog({
      "title": "支付结果回调打点",
      "time": DateTime.now().toIso8601String(),
      "result": result,
      "resultCode": resultCode,
      "goodsCode": _goodsCode,
      "rechargeCacheOrder": _rechargeCacheOrder,
      "_uuid": _uuid,
    });
  }

  // 消费订单前打点
  Future<void> _consumeOrderLog({
    String result = "success",
    int resultCode = 0,
  }) async {
    ClientRequest.sendLog({
      "title": "消费订单前打点",
      "time": DateTime.now().toIso8601String(),
      "result": result,
      "resultCode": resultCode,
      "goodsCode": _goodsCode,
      "rechargeCacheOrder": _rechargeCacheOrder,
      "_uuid": _uuid,
    });
  }

  /// 消耗订单结果回调-打点
  Future<void> _consumeOrderRespLog({
    String result = "success",
    int resultCode = 0,
  }) async {
    ClientRequest.sendLog({
      "title": "消费订单结果回调打点",
      "time": DateTime.now().toIso8601String(),
      "result": result,
      "resultCode": resultCode,
      "goodsCode": _goodsCode,
      "rechargeCacheOrder": _rechargeCacheOrder,
      "_uuid": _uuid,
    });
  }

  int? _reviewStartTime;

  Future<void> _reviewOrderLog() async {
    _reviewStartTime = DateTime.now().millisecondsSinceEpoch;
    ClientRequest.sendLog({
      "title": "恢复订单前打点",
      "time": DateTime.now().toIso8601String(),
      "goodsCode": _goodsCode,
      "rechargeCacheOrder": _rechargeCacheOrder,
      "_uuid": _uuid,
    });
  }

  Future<void> _reviewOrderRespLog() async {
    _reviewStartTime ??= DateTime.now().millisecondsSinceEpoch;
    final int reviewDuration =
        DateTime.now().millisecondsSinceEpoch - _reviewStartTime!;
    ClientRequest.sendLog({
      "title": "恢复订单结果回调打点",
      "time": DateTime.now().toIso8601String(),
      "goodsCode": _goodsCode,
      "rechargeCacheOrder": _rechargeCacheOrder,
      "_uuid": _uuid,
      "durationMs": reviewDuration,
    });
  }

  StreamSubscription<List<PurchaseDetails>>? _subscription;

  Future<void> _init() async {
    if (Platform.isIOS) {
      // ignore: deprecated_member_use
      await InAppPurchaseStoreKitPlatform.enableStoreKit1();
    }
    _subscription = InAppPurchase.instance.purchaseStream.listen(
      (purchaseDetailsList) {
        _listenToPurchaseUpdated(purchaseDetailsList);
        if (isRestore) {
          isRestore = false;
        }
      },
      onDone: () {
        _subscription?.cancel();
      },
      onError: (error) {},
    );

    // 连接商店
    final bool available = await InAppPurchase.instance.isAvailable();
    if (!available) {
      appLogger.logger.w('[IAP] 商店不可用，终止初始化');
      return;
    }
    if (orderCacheList.isNotEmpty) {
      isRestore = true;
      _uuid = const Uuid().v4();
      _reviewOrderLog();
      InAppPurchase.instance.restorePurchases();
    }
  }

  @override
  void onInit() {
    orderCacheInit();
    _init();
    super.onInit();
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
