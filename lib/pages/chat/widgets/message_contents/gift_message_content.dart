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
    const String qtyPopupTag = 'gift-qty-popup';
    final String name = (data.giftNameI18N?.showLang ?? '').trim();
    final String resolvedName = name.isNotEmpty ? name : '';
    final String? pic = data.giftPic;
    final int price = data.giftPrice ?? 0;

    SmartDialog.show(
      alignment: Alignment.center,
      maskColor: Colors.black.withValues(alpha: 0.45),
      clickMaskDismiss: true,
      onMask: () => SmartDialog.dismiss(tag: qtyPopupTag),
      builder: (BuildContext _) {
        int selected = quantityOptions.first;
        bool showDropdown = false;
        return StatefulBuilder(
          builder:
              (BuildContext context, void Function(void Function()) setState) {
                final GlobalKey qtyAnchorKey = GlobalKey();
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
                    padding: EdgeInsets.only(top: dropdownGap, left: 58.w),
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
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: AppColor.textColorPrimary.color,
                                      fontWeight: FontWeight.w500,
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
                  SmartDialog.dismiss(tag: qtyPopupTag);
                  setState(() {
                    showDropdown = false;
                  });
                }

                Future<void> openDropdown() async {
                  final BuildContext? anchorContext =
                      qtyAnchorKey.currentContext;
                  if (anchorContext == null) return;
                  setState(() {
                    showDropdown = true;
                  });
                  await SmartDialog.showAttach(
                    targetContext: anchorContext,
                    tag: qtyPopupTag,
                    alignment: Alignment.bottomLeft,
                    usePenetrate: false,
                    maskColor: Colors.transparent,
                    onMask: closeDropdown,
                    builder: (BuildContext _) =>
                        buildQuantityPopup((int option) {
                          setState(() {
                            selected = option;
                          });
                          closeDropdown();
                        }),
                  );
                  if (showDropdown) {
                    setState(() {
                      showDropdown = false;
                    });
                  }
                }

                void toggleDropdown() {
                  if (showDropdown) {
                    closeDropdown();
                  } else {
                    openDropdown();
                  }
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
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColor.textColorText9.color,
                                fontFamily: FontFamily.avenirNext,
                              ),
                            ),
                            SizedBox(height: 8.w),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Assets.images.coinsIco.image(
                                  width: priceIconSize,
                                  height: priceIconSize,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  '$price',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                    color: AppColor.textColorText5.color,
                                    fontFamily: FontFamily.avenirNext,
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
                                        borderRadius: BorderRadius.horizontal(
                                          left: Radius.circular(sendBarRadius),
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
                                              style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColor
                                                    .textColorPrimary
                                                    .color,
                                                fontFamily:
                                                    FontFamily.avenirNext,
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
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w500,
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
                          ],
                        ),
                      ),
                      Positioned(
                        top: -iconOffset,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: pic != null && pic.isNotEmpty
                              ? ExtendedImage.network(
                                  pic,
                                  width: iconSize,
                                  height: iconSize,
                                  fit: BoxFit.cover,
                                  cache: true,
                                )
                              : Assets.images.giftIco.image(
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
