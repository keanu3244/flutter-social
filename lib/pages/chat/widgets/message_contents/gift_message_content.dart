import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../../constants/app_colors.dart';
import '../../../../data/models/user_models.dart';
import '../../../../data/models/im_models.dart' as im;
import '../../../../gen/assets.gen.dart';
import '../../../../gen/fonts.gen.dart';
import '../../../../i18n/translation_keys.dart';
import '../../../../widgets/app_image.dart';
import '../../../../widgets/encrypted_asset_image.dart';
import '../../utils/chat_direction.dart';

const String _giftQtyPopupTag = 'gift-qty-popup';

/// 礼物消息内容组件，展示礼物图与数量等信息。
class GiftMessageContent extends StatelessWidget {
  const GiftMessageContent({
    super.key,
    required this.content,
    required this.isMine,
    this.onSend,
  });

  final im.GiftMessageContentData? content;
  final bool isMine;
  final Future<void> Function(int quantity)? onSend;

  @override
  Widget build(BuildContext context) {
    final im.GiftMessageContentData? rawGift = content;
    if (rawGift == null) {
      return const SizedBox.shrink();
    }
    final im.GiftMessageContentData gift = rawGift;

    final String giftName = (gift.giftNameI18N?.showLang ?? '').trim();
    final int rawQuantity = gift.num ?? 1;
    final int quantity = rawQuantity > 0 ? rawQuantity : 1;
    final String multiplySymbol = TranslationKeys.chatGiftMultiplySymbol.tr;
    final double bubbleHeight = 48.w;
    final double bubbleMaxWidth = 200.w;
    final bool iconOnStart = isMine;
    final double iconOffset = bubbleHeight / 2;
    final double leadingPadding = isMine ? 34.w : 12.w;
    final double trailingPadding = isMine ? 12.w : 34.w;

    final Widget info = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: isMine
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        if (giftName.isNotEmpty)
          Text(
            giftName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _avenirStyle(
              12.sp,
              weight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        Text(
          '$multiplySymbol$quantity',
          style: _avenirStyle(
            14.sp,
            weight: FontWeight.w700,
            color: Colors.white,
            height: 1.1,
          ),
        ),
      ],
    );

    final BorderRadius borderRadius = ChatDirection.bubbleRadius(
      context,
      isMine: isMine,
      large: 16,
      small: 4,
    );

    final Widget giftBody = Container(
      height: bubbleHeight,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        image: DecorationImage(
          image: EncryptedAssetImage(Assets.images.giftMsgBg3x.path),
          fit: BoxFit.cover,
          matchTextDirection: true,
        ),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: bubbleMaxWidth),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(width: leadingPadding),
                info,
                SizedBox(width: trailingPadding),
              ],
            ),
            PositionedDirectional(
              start: iconOnStart ? -iconOffset : null,
              end: iconOnStart ? null : -iconOffset,
              top: 0,
              bottom: 0,
              child: _GiftImage(imageUrl: gift.giftPic, size: bubbleHeight),
            ),
          ],
        ),
      ),
    );

    final Widget bubble = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _showGiftDialog(context, gift),
      child: giftBody,
    );

    final int giftPrice = gift.giftPrice ?? 0;
    final bool showReceived = !isMine && giftPrice > 0;

    final AlignmentDirectional bubbleAlignment = isMine
        ? AlignmentDirectional.centerEnd
        : AlignmentDirectional.centerStart;
    final Widget card = bubble;

    if (!showReceived) {
      return Align(
        alignment: bubbleAlignment,
        widthFactor: 1,
        heightFactor: 1,
        child: card,
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: isMine
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Align(
          alignment: bubbleAlignment,
          widthFactor: 1,
          heightFactor: 1,
          child: card,
        ),
        SizedBox(height: 6.w),
        Align(
          alignment: bubbleAlignment,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                TranslationKeys.giftReceived.tr,
                style: _avenirStyle(
                  12.sp,
                  color: AppColor.textColorText5.color,
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                '$giftPrice',
                style: _avenirStyle(
                  12.sp,
                  weight: FontWeight.w500,
                  color: AppColor.textColorText5.color,
                ),
              ),
              SizedBox(width: 4.w),
              AppImage.asset(name: Assets.images.coinsIco.path, width: 14.w, height: 14.w),
            ],
          ),
        ),
      ],
    );
  }

  void _showGiftDialog(BuildContext context, im.GiftMessageContentData gift) {
    const List<int> quantityOptions = <int>[1, 7, 17, 77, 777];
    final String name = (gift.giftNameI18N?.showLang ?? '').trim();
    final String resolvedName = name.isNotEmpty ? name : '';
    final String? pic = gift.giftPic;
    final int price = gift.giftPrice ?? 0;

    // 锚点 Key：放在 StatefulBuilder 之外，避免每次 setState 重建导致元素失活
    final GlobalKey qtyAnchorKey = GlobalKey();

    SmartDialog.show(
      alignment: Alignment.center,
      maskColor: Colors.black.withValues(alpha: 0.45),
      clickMaskDismiss: true,
      onMask: () => SmartDialog.dismiss(tag: _giftQtyPopupTag),
      builder: (BuildContext _) {
        int selected = quantityOptions.first;
        bool showDropdown = false;
        return StatefulBuilder(
          builder:
              (BuildContext context, void Function(void Function()) setState) {
                final bool isRtl =
                    Directionality.of(context) == TextDirection.rtl;
                final double dialogWidth = 262.w;
                final double dialogRadius = 16.r;
                final double iconSize = 125.w;
                final double iconOffset = 63.w;
                final double priceIconSize = 16.w;
                final double sendBarHeight = 44.w;
                final double sendBarRadius = 22.r;
                final double dropdownWidth = 120.w;
                final double dropdownHeight = 200.w;
                final double dropdownGap = 8.w;

                Widget buildQuantityPopup(ValueChanged<int> onSelect) {
                  return Padding(
                    padding: EdgeInsetsDirectional.only(
                      bottom: dropdownGap,
                      start: 58.w,
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: Container(
                        width: dropdownWidth,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 10.r,
                              offset: Offset(0, 4.w),
                            ),
                          ],
                        ),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: dropdownHeight,
                          ),
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            itemCount: quantityOptions.length,
                            itemBuilder: (BuildContext context, int index) {
                              final int option = quantityOptions[index];
                              final bool isLast =
                                  index == quantityOptions.length - 1;
                              return GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => onSelect(option),
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 8.w),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: isLast
                                            ? Colors.transparent
                                            : AppColor
                                                  .opacityColorBlack10
                                                  .color,
                                        width: 0.5,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    '$option',
                                    style: _avenirStyle(
                                      14.sp,
                                      weight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  );
                }

                void closeDropdown() {
                  if (!showDropdown) return;
                  SmartDialog.dismiss(tag: _giftQtyPopupTag);
                  setState(() {
                    showDropdown = false;
                  });
                }

                void openDropdown() {
                  // 第一次校验锚点是否仍然挂载
                  final BuildContext? preAnchor = qtyAnchorKey.currentContext;
                  if (preAnchor is! Element || !preAnchor.mounted) return;
                  setState(() => showDropdown = true);
                  // 下一帧再展示附着弹层，避免跨异步间隙使用 BuildContext
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    final BuildContext? targetContext =
                        qtyAnchorKey.currentContext;
                    if (targetContext is! Element || !targetContext.mounted) {
                      if (showDropdown) {
                        setState(() => showDropdown = false);
                      }
                      return;
                    }
                    SmartDialog.showAttach(
                      targetContext: targetContext,
                      tag: _giftQtyPopupTag,
                      alignment: isRtl ? Alignment.topRight : Alignment.topLeft,
                      usePenetrate: false,
                      maskColor: Colors.transparent,
                      onMask: closeDropdown,
                      builder: (BuildContext _) =>
                          buildQuantityPopup((int option) {
                            setState(() => selected = option);
                            closeDropdown();
                          }),
                    );
                  });
                }

                void toggleDropdown() {
                  if (showDropdown) {
                    closeDropdown();
                    return;
                  }
                  openDropdown();
                }

                return Material(
                  color: Colors.transparent,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: [
                      Container(
                        width: dialogWidth,
                        padding: EdgeInsets.fromLTRB(
                          26.w,
                          iconOffset + 16.w,
                          26.w,
                          26.w,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(dialogRadius),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              resolvedName,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: _avenirStyle(
                                20.sp,
                                weight: FontWeight.w500,
                                color: AppColor.textColorText9.color,
                              ),
                            ),
                            SizedBox(height: 8.w),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AppImage.asset(
                                  name: Assets.images.coinsIco.path,
                                  width: priceIconSize,
                                  height: priceIconSize,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  '$price',
                                  style: _avenirStyle(
                                    16.sp,
                                    color: AppColor.textColorText5.color,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 24.w),
                            Container(
                              height: sendBarHeight,
                              decoration: BoxDecoration(
                                color: AppColor.primaryColorPrimary.color,
                                borderRadius: BorderRadius.circular(
                                  sendBarRadius,
                                ),
                              ),
                              padding: EdgeInsets.all(2.w),
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: toggleDropdown,
                                    behavior: HitTestBehavior.opaque,
                                    child: Container(
                                      key: qtyAnchorKey,
                                      height: double.infinity,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12.w,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: isRtl
                                            ? BorderRadius.horizontal(
                                                right: Radius.circular(
                                                  sendBarRadius,
                                                ),
                                              )
                                            : BorderRadius.horizontal(
                                                left: Radius.circular(
                                                  sendBarRadius,
                                                ),
                                              ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SizedBox(
                                            width: 44.w,
                                            child: Text(
                                              '$selected',
                                              textAlign: TextAlign.center,
                                              style: _avenirStyle(
                                                16.sp,
                                                weight: FontWeight.w500,
                                                color: AppColor
                                                    .textColorText10
                                                    .color,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 8.w),
                                          Icon(
                                            showDropdown
                                                ? Icons.expand_less
                                                : Icons.expand_more,
                                            size: 16.w,
                                            color:
                                                AppColor.textColorText10.color,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () async {
                                        closeDropdown();
                                        final Future<void> Function(
                                          int quantity,
                                        )?
                                        callback = onSend;
                                        if (callback != null) {
                                          await callback(selected);
                                        }
                                        await SmartDialog.dismiss();
                                      },
                                      child: Center(
                                        child: Text(
                                          TranslationKeys.giftSendButton.tr,
                                          style: _avenirStyle(
                                            16.sp,
                                            weight: FontWeight.w500,
                                            color: Colors.white,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: -iconOffset,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: pic != null && pic.isNotEmpty
                              ? AppImage.network(
                                  url: pic,
                                  width: iconSize,
                                  height: iconSize,
                                  fit: BoxFit.cover,
                                )
                              : AppImage.asset(
                                  name: Assets.images.giftIco.path,
                                  width: iconSize,
                                  height: iconSize,
                                  fit: BoxFit.cover,
                                ),
                        ),
                      ),
                    ],
                  ),
                );
              },
        );
      },
    );
  }
}

TextStyle _avenirStyle(
  double size, {
  FontWeight weight = FontWeight.w400,
  Color? color,
  double? height,
}) {
  return TextStyle(
    fontSize: size,
    fontWeight: weight,
    color: color ?? AppColor.textColorPrimary.color,
    height: height,
    fontFamily: FontFamily.avenirNext,
  );
}

class _GiftImage extends StatelessWidget {
  const _GiftImage({required this.imageUrl, required this.size});

  final String? imageUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    final BorderRadius borderRadius = BorderRadius.circular(12.r);

    Widget image;
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      image = AppImage.network(
        url: imageUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
      );
    } else {
      image = AppImage.asset(
        name: Assets.images.giftIco.path,
        width: size,
        height: size,
        fit: BoxFit.cover,
      );
    }

    return SizedBox(
      width: size,
      height: size,
      child: ClipRRect(borderRadius: borderRadius, child: image),
    );
  }
}
