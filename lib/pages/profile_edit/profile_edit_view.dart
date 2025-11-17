import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inke_1v1_demo/core/error/app_exceptions.dart';

import '../../constants/app_colors.dart';
import '../../core/http/request/upload.dart';
import '../../core/logger/app_logger.dart';
import '../../i18n/index.dart';
import '../../routes/app_routes.dart';
import '../../services/user_service.dart';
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
    // 使用头像输入框控制器作为单一数据源，保证选择/上传后能即时刷新 UI
    return Center(
      child: SizedBox(
        width: 79.w,
        height: 79.w,
        child: Stack(
          children: [
            // 点击头像本体也可触发选择来源（相册/相机）
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller.avatarController,
              builder: (_, value, __) {
                final url = value.text.trim();
                return GestureDetector(
                  onTap: () => _onAvatarTap(context),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(79.w),
                    child: ExtendedImage.network(
                      url,
                      width: 79.w,
                      height: 79.w,
                      fit: BoxFit.cover,
                      cache: true,
                    ),
                  ),
                );
              },
            ),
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

  // 照片区域（设计稿样式：3x3网格，100x100，间距6px）
  Widget _photoSection(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(16.w),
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
          // 照片网格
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
            for (int i = 0; i < list.length && i < 9; i++) {
              tiles.add(
                _photoTile(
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

            // 如果照片数量少于9张，添加"添加照片"按钮
            if (list.length < 9) {
              tiles.add(_addPhotoTile(context));
            }

            return Wrap(spacing: 6.w, runSpacing: 6.w, children: tiles);
          }),
        ],
      ),
    );
  }

  // 单个照片块（100x100，带删除按钮）
  Widget _photoTile(
    String url, {
    Object? heroTag,
    VoidCallback? onTap,
    required VoidCallback onRemove,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Stack(
        children: [
          Hero(
            tag: heroTag ?? 'profile_album_$url',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: SizedBox(
                width: 100.w,
                height: 100.w,
                child: ExtendedImage.network(
                  url,
                  fit: BoxFit.cover,
                  cache: true,
                ),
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
    );
  }

  /// 生成相册缩略图与预览之间的 Hero tag，保证同一索引与 URL 对应相同 tag
  String _albumHeroTag(String url, int index) =>
      'profile_album_${index}_${url.hashCode}';

  // 添加照片按钮（100x100，虚线边框，加号图标）
  Widget _addPhotoTile(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // 弹出底部菜单选择相册或相机
        await GlobalActionSheet.show(
          context: context,
          items: [
            TranslationKeys.albumSelectFromGallery.tr,
            TranslationKeys.albumTakePhoto.tr,
          ],
          onItemTap: (index) async {
            final ImagePicker picker = ImagePicker();
            XFile? pickedFile;

            if (index == 0) {
              // 从相册选择
              pickedFile = await picker.pickImage(
                source: ImageSource.gallery,
                maxWidth: 1920,
                maxHeight: 1920,
                imageQuality: 85,
              );
            } else if (index == 1) {
              // 拍照
              pickedFile = await picker.pickImage(
                source: ImageSource.camera,
                maxWidth: 1920,
                maxHeight: 1920,
                imageQuality: 85,
              );
            }

            if (pickedFile != null) {
              await _uploadAndAddPhoto(pickedFile);
            }
          },
        );
      },
      child: Container(
        width: 100.w,
        height: 100.w,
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
    );
  }

  // 上传照片并添加到相册
  Future<void> _uploadAndAddPhoto(XFile file) async {
    try {
      // 显示加载提示
      SmartDialog.showLoading(msg: TranslationKeys.albumUploading.tr);

      // 读取文件字节
      final bytes = await file.readAsBytes();
      appLogger.d('开始上传图片: ${file.name}, 大小: ${bytes.length} bytes');

      // 上传图片
      final response = await UploadRequest.uploadImage(
        bytes: bytes,
        fileName: file.name,
      );

      // 获取上传后的 URL
      final uploadedUrl = UploadRequest.resolveUrl(response!);
      appLogger.d('图片上传成功, URL: $uploadedUrl');

      if (uploadedUrl != null && uploadedUrl.isNotEmpty) {
        // 添加到相册
        appLogger.d('开始添加到相册');
        await controller.addAlbumByUrl(uploadedUrl);
        appLogger.d('添加到相册成功');
        // 关闭加载提示
        SmartDialog.dismiss(status: SmartStatus.loading);
      } else {
        // 关闭加载提示
        SmartDialog.dismiss(status: SmartStatus.loading);
        // 显示错误提示
        SmartDialog.showToast(TranslationKeys.albumUploadFailed.tr);
        appLogger.w('上传返回的 URL 为空');
      }
    } on ServerException catch (e) {
      // 关闭加载提示
      await SmartDialog.dismiss(status: SmartStatus.loading);
      SmartDialog.showToast(e.message);
      appLogger.e('上传照片失败: $e');
    } catch (e, s) {
      // 关闭加载提示
      SmartDialog.dismiss(status: SmartStatus.loading);
      // 优先展示后端返回的 message，其次展示通用失败文案
      final ex = ExceptionHandler.handleError(e);
      SmartDialog.showToast(
        ex.message.isNotEmpty
            ? ex.message
            : TranslationKeys.albumUploadFailed.tr,
      );
      appLogger.e('上传照片失败: ${ex.message}', e, s);
    }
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
        final ImagePicker picker = ImagePicker();
        XFile? pickedFile;
        if (index == 0) {
          pickedFile = await picker.pickImage(
            source: ImageSource.gallery,
            maxWidth: 1920,
            maxHeight: 1920,
            imageQuality: 85,
          );
        } else if (index == 1) {
          pickedFile = await picker.pickImage(
            source: ImageSource.camera,
            maxWidth: 1920,
            maxHeight: 1920,
            imageQuality: 85,
          );
        }

        if (pickedFile != null) {
          await _uploadAndSetAvatar(pickedFile);
        }
      },
    );
  }

  /// 上传图片并更新头像（仅更新本页与控制器，持久化交由用户点击保存或后续处理）
  Future<void> _uploadAndSetAvatar(XFile file) async {
    try {
      SmartDialog.showLoading(msg: TranslationKeys.albumUploading.tr);
      final bytes = await file.readAsBytes();
      appLogger.d('开始上传头像: ${file.name}, 大小: ${bytes.length} bytes');

      final response = await UploadRequest.uploadImage(
        bytes: bytes,
        fileName: file.name,
      );

      final uploadedUrl = UploadRequest.resolveUrl(response!);
      appLogger.d('头像上传成功, URL: $uploadedUrl');

      if (uploadedUrl != null && uploadedUrl.isNotEmpty) {
        // 更新头像输入框，触发 ValueListenableBuilder 刷新头像
        controller.avatarController.text = uploadedUrl;
        SmartDialog.dismiss(status: SmartStatus.loading);
      } else {
        SmartDialog.dismiss(status: SmartStatus.loading);
        SmartDialog.showToast(TranslationKeys.albumUploadFailed.tr);
        appLogger.w('上传返回的头像 URL 为空');
      }
    } on ServerException catch (e) {
      await SmartDialog.dismiss(status: SmartStatus.loading);
      SmartDialog.showToast(e.message);
      appLogger.e('上传头像失败: $e');
    } catch (e, s) {
      SmartDialog.dismiss(status: SmartStatus.loading);
      final ex = ExceptionHandler.handleError(e);
      SmartDialog.showToast(
        ex.message.isNotEmpty
            ? ex.message
            : TranslationKeys.albumUploadFailed.tr,
      );
      appLogger.e('上传头像失败: ${ex.message}', e, s);
    }
  }

  // 个性签名区域：整卡可点击，跳转文本编辑页
  Widget _signatureSection() {
    Future<void> openEditor() async {
      final result = await AppRoute.textEdit.toNamed(
        arguments: TextEditArguments(
          title: TranslationKeys.profileSignature.tr,
          placeholder: TranslationKeys.textEditSignaturePlaceholder.tr,
          initialText: controller.signatureController.text,
          maxLength: 300,
        ),
      );
      if (result != null && result is String && result.isNotEmpty) {
        controller.signatureController.text = result;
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
              // 签名文本预览（仅展示，不再单独包裹点击）
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller.signatureController,
                builder: (context, value, child) {
                  final text = value.text;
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
                },
              ),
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
            customValue: ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller.nickController,
              builder: (context, value, child) {
                return Text(
                  value.text.isEmpty ? '' : value.text,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColor.textColorText9.color,
                    fontWeight: FontWeight.w500,
                  ),
                );
              },
            ),
            showArrow: true,
            onTap: () async {
              // 跳转到文本编辑页
              final result = await AppRoute.textEdit.toNamed(
                arguments: TextEditArguments(
                  title: TranslationKeys.profileNickname.tr,
                  placeholder: TranslationKeys.textEditNicknamePlaceholder.tr,
                  initialText: controller.nickController.text,
                  maxLength: 30,
                ),
              );
              if (result != null && result is String && result.isNotEmpty) {
                controller.nickController.text = result;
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
                      color: controller.gender.value == 1
                          ? AppColor.secondaryColorSecondaryRed.color
                          : AppColor.maleColor.color,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      controller.gender.value == 1 ? Icons.female : Icons.male,
                      size: 12.w,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    controller.gender.value == 1
                        ? TranslationKeys.genderFemale.tr
                        : TranslationKeys.genderMale.tr,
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
            customValue: ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller.birthController,
              builder: (context, value, child) {
                return Text(
                  value.text,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColor.textColorText9.color,
                    fontWeight: FontWeight.w500,
                  ),
                );
              },
            ),
            showArrow: true,
            onTap: () async {
              final now = DateTime.now();
              final initial =
                  _tryParseDate(controller.birthController.text) ??
                  DateTime(now.year - 18, now.month, now.day);
              final picked = await showDatePicker(
                context: context,
                initialDate: initial,
                firstDate: DateTime(1950, 1, 1),
                lastDate: now,
              );
              if (picked != null) {
                controller.birthController.text =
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
