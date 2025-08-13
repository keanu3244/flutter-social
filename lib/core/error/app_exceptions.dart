import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../i18n/index.dart';

class AppException implements Exception {
  final String message;
  final String? code;
  final int? statusCode;

  AppException({
    required this.message,
    this.code,
    this.statusCode,
  });

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  NetworkException({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class ServerException extends AppException {
  ServerException({required String message, String? code, int? statusCode})
      : super(message: message, code: code, statusCode: statusCode);
}

class UnauthorizedException extends AppException {
  UnauthorizedException({String? message})
      : super(message: message ?? TranslationKeys.unauthorized.tr, code: 'UNAUTHORIZED', statusCode: 401);
}

class ForbiddenException extends AppException {
  ForbiddenException({String? message})
      : super(message: message ?? TranslationKeys.forbidden.tr, code: 'FORBIDDEN', statusCode: 403);
}

class NotFoundException extends AppException {
  NotFoundException({String? message})
      : super(message: message ?? TranslationKeys.notFound.tr, code: 'NOT_FOUND', statusCode: 404);
}

class ExceptionHandler {
  static AppException handleError(dynamic error) {
    if (error is DioError) {
      return _handleDioError(error);
    }
    
    if (error is AppException) {
      return error;
    }

    return AppException(message: error.toString());
  }

  static AppException _handleDioError(DioError error) {
    switch (error.type) {
      case DioErrorType.connectionTimeout:
        return NetworkException(
          message: TranslationKeys.httpConnectTimeout.tr,
          code: 'TIMEOUT',
        );
      case DioErrorType.sendTimeout:
        return NetworkException(
          message: TranslationKeys.httpSendTimeout.tr,
          code: 'TIMEOUT',
        );
      case DioErrorType.receiveTimeout:
        return NetworkException(
          message: TranslationKeys.httpReceiveTimeout.tr,
          code: 'TIMEOUT',
        );
      
      case DioErrorType.unknown:
        return NetworkException(
          message: TranslationKeys.networkError.tr,
          code: 'NETWORK_ERROR',
        );
      
      case DioErrorType.cancel:
        return NetworkException(
          message: TranslationKeys.httpCancel.tr,
          code: 'CANCELLED',
        );
      
      case DioErrorType.badResponse:
        return _handleStatusCodeError(error);
      
      default:
        return AppException(message: TranslationKeys.systemError.tr);
    }
  }

  static AppException _handleStatusCodeError(DioError error) {
    final statusCode = error.response?.statusCode;
    final message = _extractErrorMessage(error.response?.data);

    switch (statusCode) {
      case 400:
        return ServerException(
          message: message ?? TranslationKeys.requestFailed.tr,
          statusCode: statusCode,
        );
      
      case 401:
        return UnauthorizedException(message: message);
      
      case 403:
        return ForbiddenException(message: message);
      
      case 404:
        return NotFoundException(message: message);
      
      case 422:
        return ServerException(
          message: message ?? TranslationKeys.requestFailed.tr,
          statusCode: statusCode,
        );
      
      case 500:
      case 502:
      case 503:
      case 504:
        return ServerException(
          message: message ?? TranslationKeys.internalServerError.tr,
          statusCode: statusCode,
        );
      
      default:
        return ServerException(
          message: message ?? TranslationKeys.systemError.tr,
          statusCode: statusCode,
        );
    }
  }

  static String? _extractErrorMessage(dynamic responseData) {
    if (responseData == null) return null;
    
    if (responseData is Map<String, dynamic>) {
      return responseData['message'] ?? 
             responseData['error'] ?? 
             responseData['msg'];
    }
    
    if (responseData is String) {
      return responseData;
    }
    
    return null;
  }
}