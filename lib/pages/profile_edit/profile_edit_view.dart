import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../constants/app_colors.dart';
import '../../data/models/user_models.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import '../../services/user_service.dart';
import '../../widgets/app_image.dart';
import '../../widgets/global_action_sheet.dart';
import '../../widgets/image_preview/fullscreen_image_gallery.dart';
import '../text_edit/text_edit_logic.dart';
import 'profile_edit_logic.dart';

/// 我的资料编辑页 View
class ProfileEditView extends GetView<ProfileEditLogic> {
  const ProfileEditView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.bgColorBg3.color,
      appBar: AppBar(
        title: Text(TranslationKeys.profileEditTitle.tr),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          // 保存按钮
          Obx(
            () => TextButton(
              onPressed: controller.saving.value ? null : controller.save,
              child: controller.saving.value
                  ? SizedBox(
                      width: 16.w,
                      height: 16.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColor.primaryColorPrimary.color,
                        ),
                      ),
                    )
                  : Text(
                      TranslationKeys.profileSave.tr,
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: AppColor.primaryColorPrimary.color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // 头像区域（居中）
          Container(
            color: Colors.white,
            padding: EdgeInsets.only(top: 12.w, bottom: 24.w),
            child: _avatarSection(context),
          ),
          SizedBox(height: 10.w),
          // 照片区域
          _photoSection(context),
          SizedBox(height: 10.w),
          // 个性签名区域
          _signatureSection(),
          SizedBox(height: 10.w),
          // 基本资料区域
          _basicDataSection(context),
        ],
      ),
    );
  }

  // 头像区域（设计稿样式：居中显示，带相机编辑按钮）
  Widget _avatarSection(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 79.w,
        height: 79.w,
        child: Stack(
          children: [
            // 点击头像本体也可触发选择来源（相册/相机）
            Obx(() {
              final url = controller.avatar.value.trim();
              return GestureDetector(
                onTap: () => _onAvatarTap(context),
                child: AppImage.network(
                  url: url,
                  width: 79.w,
                  height: 79.w,
                  fit: BoxFit.cover,
                  shape: AppImageShape.circle,
                ),
              );
            }),
            // 相机编辑按钮（右下角）
            Positioned(
              right: 0,
              bottom: 0,
              child: GestureDetector(
                onTap: () => _onAvatarTap(context),
                child: Container(
                  width: 24.w,
                  height: 24.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF811C), Color(0xFFFF811C)],
                    ),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    size: 12.w,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 照片区域（设计稿样式：3x3九宫格，自适应宽度，间距6px）
  Widget _photoSection(BuildContext context) {
    // 九宫格常量
    const int crossAxisCount = 3;
    final double spacing = 6.w;
    final double padding = 16.w;

    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题行
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                TranslationKeys.album.tr,
                style: TextStyle(
                  fontSize: 18.sp,
                  color: AppColor.textColorText9.color,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16.w,
                color: AppColor.textColorText4.color,
              ),
            ],
          ),
          SizedBox(height: 6.w),
          // 照片网格 - 使用 LayoutBuilder 获取可用宽度，计算每个格子的尺寸
          Obx(() {
            final list = controller.albums;
            final loading = controller.albumLoading.value;

            if (loading && list.isEmpty) {
              return SizedBox(
                height: 100.w,
                child: const Center(child: CircularProgressIndicator()),
              );
            }

            // 构建照片列表（包含现有照片和添加按钮）
            final tiles = <Widget>[];

            // 添加现有照片
            for (int i = 0; i < list.length && i < ProfileEditLogic.maxAlbumCount; i++) {
              tiles.add(
                _photoTileBuilder(
                  list[i].pic,
                  heroTag: _albumHeroTag(list[i].pic, i),
                  onTap: () async {
                    // 预览相册：传入全部 URL，并定位到当前索引
                    final urls = list.map((e) => e.pic).toList(growable: false);
                    await showFullscreenImageGallery(
                      context: context,
                      config: ImagePreviewConfig(
                        urls: urls,
                        initialIndex: i,
                        heroTagBuilder: (idx) => _albumHeroTag(urls[idx], idx),
                      ),
                    );
                  },
                  onRemove: () {
                    controller.deleteAlbumAt(i);
                  },
                ),
              );
            }

            // 如果照片数量少于最大值且未在操作中，添加"添加照片"按钮
            if (list.length < ProfileEditLogic.maxAlbumCount && !controller.albumOperating.value) {
              tiles.add(_addPhotoTileBuilder(context));
            }

            // 使用 LayoutBuilder 计算动态尺寸
            return LayoutBuilder(
              builder: (context, constraints) {
                // 计算每个格子的宽度：(可用宽度 - 间距总和) / 列数
                final itemWidth = (constraints.maxWidth - spacing * (crossAxisCount - 1)) / crossAxisCount;

                // 计算需要的行数
                final rowCount = (tiles.length / crossAxisCount).ceil();
                // 计算总高度
                final totalHeight = rowCount * itemWidth + (rowCount - 1) * spacing;

                return SizedBox(
                  height: totalHeight > 0 ? totalHeight : itemWidth,
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: spacing,
                      mainAxisSpacing: spacing,
                      childAspectRatio: 1.0, // 正方形
                    ),
                    itemCount: tiles.length,
                    itemBuilder: (context, index) => tiles[index],
                  ),
                );
              },
            );
          }),
        ],
      ),
    );
  }

  // 单个照片块（自适应尺寸，带删除按钮）- 用于 GridView
  Widget _photoTileBuilder(
    String url, {
    Object? heroTag,
    VoidCallback? onTap,
    required VoidCallback onRemove,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 1.0,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: heroTag ?? 'profile_album_$url',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: AppImage.network(
                  url: url,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // 删除按钮（右上角）
            Positioned(
              right: 2.w,
              top: 2.w,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onRemove,
                child: Container(
                  width: 16.w,
                  height: 16.w,
                  decoration: BoxDecoration(
                    color: AppColor.opacityColorBlack50.color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColor.opacityColorWhite30.color,
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.close,
                    size: 10.w,
                    color: AppColor.opacityColorWhite80.color,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 生成相册缩略图与预览之间的 Hero tag，保证同一索引与 URL 对应相同 tag
  String _albumHeroTag(String url, int index) =>
      'profile_album_${index}_${url.hashCode}';

  // 添加照片按钮（自适应尺寸，虚线边框，加号图标）- 用于 GridView
  Widget _addPhotoTileBuilder(BuildContext context) {
    return GestureDetector(
      onTap: () => _pickAndUploadPhoto(context),
      child: AspectRatio(
        aspectRatio: 1.0,
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.fillColorFillGrey1.color,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: AppColor.borderColorBorder1.color,
              width: 1,
            ),
          ),
          child: Icon(
            Icons.add,
            size: 32.w,
            color: AppColor.textColorText5.color,
          ),
        ),
      ),
    );
  }

  /// 选择并上传相册照片
  Future<void> _pickAndUploadPhoto(BuildContext context) async {
    await GlobalActionSheet.show(
      context: context,
      items: [
        TranslationKeys.albumSelectFromGallery.tr,
        TranslationKeys.albumTakePhoto.tr,
      ],
      onItemTap: (index) async {
        final source = index == 0 ? ImageSource.gallery : ImageSource.camera;
        final pickedFile = await controller.pickImage(source);
        if (pickedFile != null) {
          await controller.uploadAndAddPhoto(pickedFile);
        }
      },
    );
  }

  /// 头像选择来源（相册/相机）并触发上传与设置
  Future<void> _onAvatarTap(BuildContext context) async {
    await GlobalActionSheet.show(
      context: context,
      items: [
        TranslationKeys.albumSelectFromGallery.tr,
        TranslationKeys.albumTakePhoto.tr,
      ],
      onItemTap: (index) async {
        final source = index == 0 ? ImageSource.gallery : ImageSource.camera;
        final pickedFile = await controller.pickImage(source);
        if (pickedFile != null) {
          await controller.updateAvatar(pickedFile);
        }
      },
    );
  }

  // 个性签名区域：整卡可点击，跳转文本编辑页
  Widget _signatureSection() {
    Future<void> openEditor() async {
      final result = await AppRoute.textEdit.toNamed(
        arguments: TextEditArguments(
          title: TranslationKeys.profileSignature.tr,
          placeholder: TranslationKeys.textEditSignaturePlaceholder.tr,
          initialText: controller.signature.value,
          maxLength: 300,
        ),
      );
      if (result != null && result is String && result.isNotEmpty) {
        controller.signature.value = result;
      }
    }

    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: openEditor,
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 标题行
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    TranslationKeys.personalSignature.tr,
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: AppColor.textColorText9.color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16.w,
                    color: AppColor.textColorText4.color,
                  ),
                ],
              ),
              SizedBox(height: 6.w),
              // 签名文本预览
              Obx(() {
                final text = controller.signature.value;
                return Text(
                  text.isEmpty
                      ? TranslationKeys.textEditSignaturePlaceholder.tr
                      : text,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: text.isEmpty
                        ? AppColor.textColorText5.color
                        : AppColor.textColorText7.color,
                    height: 1.5,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  // 基本资料区域（设计稿样式：列表项布局）
  Widget _basicDataSection(BuildContext context) {
    final info = UserService.to.userInfo;

    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题
          Text(
            TranslationKeys.basicData.tr,
            style: TextStyle(
              fontSize: 18.sp,
              color: AppColor.textColorText9.color,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 6.w),
          // 昵称
          _dataItem(
            label: TranslationKeys.profileNickname.tr,
            customValue: Obx(() {
              return Text(
                controller.nick.value.isEmpty ? '' : controller.nick.value,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColor.textColorText9.color,
                  fontWeight: FontWeight.w500,
                ),
              );
            }),
            showArrow: true,
            onTap: () async {
              // 跳转到文本编辑页
              final result = await AppRoute.textEdit.toNamed(
                arguments: TextEditArguments(
                  title: TranslationKeys.profileNickname.tr,
                  placeholder: TranslationKeys.textEditNicknamePlaceholder.tr,
                  initialText: controller.nick.value,
                  maxLength: 30,
                ),
              );
              if (result != null && result is String && result.isNotEmpty) {
                controller.nick.value = result;
              }
            },
          ),
          _divider(),
          // 用户ID（不可编辑）
          _dataItem(
            label: TranslationKeys.profileUserId.tr,
            value: info?.uid.toString() ?? '',
            valueColor: AppColor.textColorText5.color,
          ),
          _divider(),
          // 性别
          Obx(
            () => _dataItem(
              label: TranslationKeys.profileGender.tr,
              customValue: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 16.w,
                    height: 16.w,
                    decoration: BoxDecoration(
                      color: controller.gender.value.color,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: AppImage.asset(
                      name: controller.gender.value.icon.path,
                      width: 12.w,
                      height: 12.w,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    controller.gender.value.label,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColor.textColorText5.color,
                    ),
                  ),
                ],
              ),
            ),
          ),
          _divider(),
          // 生日
          _dataItem(
            label: TranslationKeys.profileBirth.tr,
            customValue: Obx(() {
              return Text(
                controller.birth.value,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColor.textColorText9.color,
                  fontWeight: FontWeight.w500,
                ),
              );
            }),
            showArrow: true,
            onTap: () async {
              final now = DateTime.now();
              // 最晚可选日期为 18 年前（必须满 18 岁）
              final maxDate = DateTime(now.year - 18, now.month, now.day);
              final parsedDate = _tryParseDate(controller.birth.value);
              // 确保初始日期在有效范围内
              DateTime initial = parsedDate ?? maxDate;
              if (initial.isAfter(maxDate)) {
                initial = maxDate;
              }
              final picked = await showDatePicker(
                context: context,
                initialDate: initial,
                firstDate: DateTime(1950, 1, 1),
                lastDate: maxDate,
              );
              if (picked != null) {
                controller.birth.value =
                    '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
              }
            },
          ),
          _divider(),
          // 国籍（从用户信息使用 countryFlag + countryName 展示）
          _dataItem(
            label: TranslationKeys.profileNationality.tr,
            customValue: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if ((info?.countryFlag ?? '').isNotEmpty)
                  Container(
                    width: 18.w,
                    height: 14.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.r),
                      image: DecorationImage(
                        image: NetworkImage(info!.countryFlag!),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                if ((info?.countryFlag ?? '').isNotEmpty) SizedBox(width: 6.w),
                Text(
                  (info?.countryName ?? ''),
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColor.textColorText5.color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 数据项组件
  Widget _dataItem({
    required String label,
    dynamic value,
    Widget? customValue,
    Color? valueColor,
    bool showArrow = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        height: 40.w,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16.sp,
                color: AppColor.textColorText7.color,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (customValue != null)
                  customValue
                else
                  Text(
                    value.toString(),
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: valueColor ?? AppColor.textColorText9.color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                if (showArrow) ...[
                  SizedBox(width: 6.w),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16.w,
                    color: AppColor.textColorText4.color,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 分割线
  Widget _divider() {
    return Container(height: 1, color: AppColor.borderColorBorder1.color);
  }

  // 安全解析 YYYY-MM-DD 字符串为日期，失败返回 null
  DateTime? _tryParseDate(String text) {
    final value = text.trim();
    if (value.isEmpty) return null;
    try {
      final parts = value.split('-');
      if (parts.length == 3) {
        final y = int.parse(parts[0]);
        final m = int.parse(parts[1]);
        final d = int.parse(parts[2]);
        return DateTime(y, m, d);
      }
      return DateTime.tryParse(value);
    } catch (_) {
      return null;
    }
  }
}
