import 'package:dio/dio.dart';
import '../../error/app_exceptions.dart';
import '../../utils/toast_util.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final exception = ExceptionHandler.handleError(err);

    // 根据错误类型决定是否显示toast
    if (_shouldShowToast(exception)) {
      _showErrorToast(exception.message);
    }

    super.onError(err, handler);
  }

  bool _shouldShowToast(AppException exception) {
    // 以下情况不显示toast:
    // 1. 请求取消
    // 2. 401未授权（通常由登录逻辑处理）
    if (exception.code == 'CANCELLED' ||
        exception.code == null ||
        exception.code!.isEmpty) {
      return false;
    }
    if (exception is UnauthorizedException) return false;

    return true;
  }

  void _showErrorToast(String message) {
    ToastUtil.show(message);
  }
}
