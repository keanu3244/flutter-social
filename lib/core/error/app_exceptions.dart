import 'package:dio/dio.dart';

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
      : super(message: message ?? 'Unauthorized access', code: 'UNAUTHORIZED', statusCode: 401);
}

class ForbiddenException extends AppException {
  ForbiddenException({String? message})
      : super(message: message ?? 'Access forbidden', code: 'FORBIDDEN', statusCode: 403);
}

class NotFoundException extends AppException {
  NotFoundException({String? message})
      : super(message: message ?? 'Resource not found', code: 'NOT_FOUND', statusCode: 404);
}

class ValidationException extends AppException {
  ValidationException({String? message})
      : super(message: message ?? 'Validation failed', code: 'VALIDATION_ERROR', statusCode: 422);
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
      case DioErrorType.sendTimeout:
      case DioErrorType.receiveTimeout:
        return NetworkException(
          message: '连接超时，请检查网络连接',
          code: 'TIMEOUT',
        );
      
      case DioErrorType.unknown:
        return NetworkException(
          message: '网络错误，请检查网络连接',
          code: 'NETWORK_ERROR',
        );
      
      case DioErrorType.cancel:
        return NetworkException(
          message: '请求被取消',
          code: 'CANCELLED',
        );
      
      case DioErrorType.badResponse:
        return _handleStatusCodeError(error);
      
      default:
        return AppException(message: '发生未知错误');
    }
  }

  static AppException _handleStatusCodeError(DioError error) {
    final statusCode = error.response?.statusCode;
    final message = _extractErrorMessage(error.response?.data);

    switch (statusCode) {
      case 400:
        return ValidationException(message: message ?? '请求参数错误');
      
      case 401:
        return UnauthorizedException(message: message ?? '未授权访问');
      
      case 403:
        return ForbiddenException(message: message ?? '访问被禁止');
      
      case 404:
        return NotFoundException(message: message ?? '资源未找到');
      
      case 422:
        return ValidationException(message: message ?? '数据验证失败');
      
      case 500:
      case 502:
      case 503:
      case 504:
        return ServerException(
          message: message ?? '服务器错误，请稍后重试',
          statusCode: statusCode,
        );
      
      default:
        return ServerException(
          message: message ?? '发生未知错误',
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