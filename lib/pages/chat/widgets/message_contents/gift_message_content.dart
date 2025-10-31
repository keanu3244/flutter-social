import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../../constants/app_colors.dart';
import '../../../../data/models/im_models.dart' as im;
import '../../../../data/models/user_models.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/fonts.gen.dart';
import '../../../../i18n/translation_keys.dart';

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
    final im.GiftMessageContentData? data = content;
    final String giftName = (data?.giftNameI18N?.showLang ?? '').trim();
    final int rawQuantity = content?.num ?? 1;
    final int quantity = rawQuantity > 0 ? rawQuantity : 1;
    final String multiplySymbol = TranslationKeys.chatGiftMultiplySymbol.tr;
    final double bubbleHeight = 48.w;
    final double bubbleMaxWidth = 200.w;
    final bool iconOnStart = isMine ? true : false;
    final double iconOffset = bubbleHeight / 2;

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
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              fontFamily: FontFamily.avenirNext,
            ),
          ),
        Text(
          '$multiplySymbol$quantity',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            height: 1.1,
            fontFamily: FontFamily.avenirNext,
          ),
        ),
      ],
    );

    final TextDirection direction = Directionality.of(context);
    final bool alignRight = direction == TextDirection.ltr ? isMine : !isMine;
    final bool tailOnStart = !alignRight;
    final Radius large = Radius.circular(16.r);
    final Radius small = Radius.circular(4.r);
    final BorderRadius borderRadius = BorderRadius.only(
      topLeft: tailOnStart ? small : large,
      topRight: tailOnStart ? large : small,
      bottomLeft: large,
      bottomRight: large,
    );

    final Widget giftBody = Container(
      height: bubbleHeight,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        image: DecorationImage(
          image: Assets.images.giftMsgBg3x.provider(),
          fit: BoxFit.cover,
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
                SizedBox(width: isMine ? 34.w : 12.w),
                info,
                SizedBox(width: isMine ? 12.w : 34.w),
              ],
            ),
            PositionedDirectional(
              start: iconOnStart ? -iconOffset : null,
              end: iconOnStart ? null : -iconOffset,
              top: 0,
              bottom: 0,
              child: _GiftImage(imageUrl: content?.giftPic, size: bubbleHeight),
            ),
          ],
        ),
      ),
    );

    final Widget bubble = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: data == null ? null : () => _showGiftDialog(context, data),
      child: giftBody,
    );

    final bool showReceived = !isMine && (data?.giftPrice ?? 0) > 0;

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
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColor.textColorText5.color,
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                '${data!.giftPrice}',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColor.textColorText5.color,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 4.w),
              Assets.images.coinsIco.image(width: 14.w, height: 14.w),
            ],
          ),
        ),
      ],
    );
  }

  void _showGiftDialog(BuildContext context, im.GiftMessageContentData data) {
    const List<int> quantityOptions = <int>[1, 7, 17, 77, 777];
    final String name = (data.giftNameI18N?.showLang ?? '').trim();
    final String resolvedName = name.isNotEmpty ? name : '';
    final String? pic = data.giftPic;
    final int price = data.giftPrice ?? 0;

    SmartDialog.show(
      alignment: Alignment.center,
      maskColor: Colors.black.withValues(alpha: 0.45),
      clickMaskDismiss: true,
      builder: (BuildContext _) {
        int selected = quantityOptions.first;
        bool showDropdown = false;
        return StatefulBuilder(
          builder: (BuildContext context, void Function(void Function()) setState) {
            return Material(
              color: Colors.transparent,
              child: Container(
                width: 280.w,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: pic != null && pic.isNotEmpty
                          ? ExtendedImage.network(
                              pic,
                              width: 96.w,
                              height: 96.w,
                              fit: BoxFit.cover,
                              cache: true,
                            )
                          : Assets.images.giftIco.image(
                              width: 96.w,
                              height: 96.w,
                              fit: BoxFit.cover,
                            ),
                    ),
                    SizedBox(height: 12.w),
                    Text(
                      resolvedName,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textColorPrimary.color,
                        fontFamily: FontFamily.avenirNext,
                      ),
                    ),
                    SizedBox(height: 12.w),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Assets.images.coinsIco.image(width: 18.w, height: 18.w),
                        SizedBox(width: 6.w),
                        Text(
                          '$price',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColor.textColorText5.color,
                            fontFamily: FontFamily.avenirNext,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.w),
                    SizedBox(
                      height: 60.w,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            height: 60.w,
                            decoration: BoxDecoration(
                              color: AppColor.primaryColorPrimary.color,
                              borderRadius: BorderRadius.circular(32.r),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 4.w,
                              vertical: 4.w,
                            ),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      showDropdown = !showDropdown;
                                    });
                                  },
                                  behavior: HitTestBehavior.opaque,
                                  child: Container(
                                    height: double.infinity,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 18.w,
                                      vertical: 8.w,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(32.r),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(
                                          width: 52.w,
                                          child: Text(
                                            '$selected',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: AppColor
                                                  .textColorPrimary
                                                  .color,
                                              fontFamily: FontFamily.avenirNext,
                                            ),
                                          ),
                                        ),
                                        Icon(
                                          showDropdown
                                              ? Icons.expand_less
                                              : Icons.expand_more,
                                          size: 18.sp,
                                          color:
                                              AppColor.textColorPrimary.color,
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
                                      final Future<void> Function(int quantity)?
                                      callback = onSend;
                                      if (callback != null) {
                                        await callback(selected);
                                      }
                                      await SmartDialog.dismiss();
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: double.infinity,
                                      child: Text(
                                        TranslationKeys.giftSendButton.tr,
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                          fontFamily: FontFamily.avenirNext,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (showDropdown)
                            Positioned(
                              top: 64.w,
                              left: 0,
                              child: Container(
                                width: 140.w,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.12,
                                      ),
                                      offset: Offset(0, 8.w),
                                      blurRadius: 20.r,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: quantityOptions
                                      .map(
                                        (int option) => GestureDetector(
                                          behavior: HitTestBehavior.opaque,
                                          onTap: () {
                                            setState(() {
                                              selected = option;
                                              showDropdown = false;
                                            });
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            padding: EdgeInsets.symmetric(
                                              vertical: 12.w,
                                            ),
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              border: Border(
                                                bottom: BorderSide(
                                                  color:
                                                      option ==
                                                          quantityOptions.last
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
                                              style: TextStyle(
                                                fontSize: 15.sp,
                                                color: AppColor
                                                    .textColorPrimary
                                                    .color,
                                                fontFamily:
                                                    FontFamily.avenirNext,
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    SizedBox(height: showDropdown ? 80.w : 0),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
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
      image = ExtendedImage.network(
        imageUrl!,
        width: size,
        height: size,
        fit: BoxFit.cover,
        cache: true,
      );
    } else {
      image = Assets.images.giftIco.image(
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
