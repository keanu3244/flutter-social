import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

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
  });

  final im.GiftMessageContentData? content;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final String giftName = (content?.giftNameI18N?.showLang ?? '').trim();
    final int rawQuantity = content?.num ?? 1;
    final int quantity = rawQuantity > 0 ? rawQuantity : 1;
    final String multiplySymbol = TranslationKeys.chatGiftMultiplySymbol.tr;
    final TextDirection direction = Directionality.of(context);
    final bool bubbleOnRight = direction == TextDirection.ltr
        ? isMine
        : !isMine;
    final bool overflowToRight = !bubbleOnRight;
    final bool iconBeforeText = bubbleOnRight;
    final double bubbleHeight = 48.w;
    final double bubbleMaxWidth = 200.w;
    final double insideSpacing = 0.w;
    final double horizontalPadding = 12.w;

    final Widget info = Column(
      mainAxisSize: MainAxisSize.min,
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

    return SizedBox(
      height: bubbleHeight,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: bubbleMaxWidth),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (iconBeforeText) ...[
              _GiftImageOverflow(
                imageUrl: content?.giftPic,
                size: bubbleHeight,
                overflowToRight: overflowToRight,
              ),
              SizedBox(width: insideSpacing),
            ],
            Flexible(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: info,
              ),
            ),
            if (!iconBeforeText) ...[
              SizedBox(width: insideSpacing),
              _GiftImageOverflow(
                imageUrl: content?.giftPic,
                size: bubbleHeight,
                overflowToRight: overflowToRight,
              ),
            ],
          ],
        ),
      ),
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

class _GiftImageOverflow extends StatelessWidget {
  const _GiftImageOverflow({
    required this.imageUrl,
    required this.size,
    required this.overflowToRight,
  });

  final String? imageUrl;
  final double size;
  final bool overflowToRight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size / 2,
      height: size,
      child: OverflowBox(
        alignment: overflowToRight
            ? Alignment.centerLeft
            : Alignment.centerRight,
        minWidth: size,
        maxWidth: size,
        minHeight: size,
        maxHeight: size,
        child: _GiftImage(imageUrl: imageUrl, size: size),
      ),
    );
  }
}
