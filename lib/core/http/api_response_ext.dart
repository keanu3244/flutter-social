import '../../data/models/api_response.dart';
import '../error/app_exceptions.dart';
import '../../i18n/index.dart';
import 'package:get/get.dart';

extension ApiResponseX<T> on ApiResponse<T> {
  /// Throws AppException when dm_error != 0
  void ensureSuccess() {
    if (isError) {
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
