import '../../data/models/api_response.dart';
import '../error/app_exceptions.dart';
import '../../i18n/index.dart';
import 'package:get/get.dart';
import '../../services/user_service.dart';
import '../../routes/app_routes.dart';

extension ApiResponseX<T> on ApiResponse<T> {
  /// Throws AppException when dm_error != 0
  void ensureSuccess() {
    if (isError) {
      // 业务约定：dm_error 为 604 表示 token 过期，需要退出到登录页
      if (dmError == 604) {
        _handleTokenExpired();
        // 抛出未授权异常，交给统一错误处理器（不再 toast）
        throw UnauthorizedException();
      }

      throw ServerException(
        message: (errorMsg.isNotEmpty ? errorMsg : TranslationKeys.requestFailed.tr),
        code: 'API_ERROR',
        statusCode: dmError,
      );
    }
  }

  /// Ensure success and return non-null data, otherwise throws.
  T requireData() {
    ensureSuccess();
    final value = data;
    if (value == null) {
      throw AppException(message: TranslationKeys.systemError.tr);
    }
    return value as T;
  }
}

// 防抖：避免并发请求同时触发多次跳转
bool _isHandlingTokenExpired = false;

void _handleTokenExpired() {
  if (_isHandlingTokenExpired) return;
  _isHandlingTokenExpired = true;

  try {
    if (Get.isRegistered<UserService>()) {
      // 清理本地登录态
      UserService.to.clearAuth();
    }
    // 跳转到登录页，替换路由栈
    Get.offAllNamed(AppRoutes.login);
  } finally {
    // 放到下一帧再允许二次触发，避免短时间内重复
    Future.microtask(() => _isHandlingTokenExpired = false);
  }
}
