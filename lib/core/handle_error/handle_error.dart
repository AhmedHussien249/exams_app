import 'package:dio/dio.dart';
import 'package:exams_app/core/constants/api_errors_constants';
import 'dart:developer';

class ErrorHandler {
  static String handleError(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    }
    return ApiErrorsConstants.unknownError;
  }

  static String _handleDioError(DioException error) {
    log('🔍 DioException Type: ${error.type}');
    log('🔍 Status Code: ${error.response?.statusCode}');
    log('🔍 Response Data: ${error.response?.data}');
    
    return switch (error.type) {
      DioExceptionType.connectionTimeout => ApiErrorsConstants.connectionTimeoutError,
      DioExceptionType.sendTimeout => ApiErrorsConstants.sendTimeoutError,
      DioExceptionType.receiveTimeout => ApiErrorsConstants.receiveTimeoutError,
      DioExceptionType.badResponse => _handleBadResponse(error),
      DioExceptionType.cancel => ApiErrorsConstants.requestCancelledError,
      DioExceptionType.connectionError => ApiErrorsConstants.connectionError,
      DioExceptionType.badCertificate => ApiErrorsConstants.badCertificateError,
      DioExceptionType.unknown => _handleUnknownError(error),
    };
  }

  static String _handleBadResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    
    log('🔍 Handling Bad Response - Status: $statusCode');
    
    // استخرج الرسالة من الـ response الأول
    final extractedMessage = _extractErrorMessage(error);
    
    log('✅ Extracted Message: $extractedMessage');
    
    return switch (statusCode) {
      400 => extractedMessage ?? ApiErrorsConstants.badRequestError,
      401 => extractedMessage ?? ApiErrorsConstants.unauthorizedError,
      403 => extractedMessage ?? ApiErrorsConstants.forbiddenError,
      404 => extractedMessage ?? 'Email not found. Please check and try again.',
      422 => extractedMessage ?? 'Validation error. Please check your input.',
      500 => ApiErrorsConstants.internalServerError,
      503 => ApiErrorsConstants.serviceUnavailableError,
      _ => extractedMessage ?? ApiErrorsConstants.defaultError,
    };
  }

  static String? _extractErrorMessage(DioException error) {
    try {
      final data = error.response?.data;
      
      log('🔍 Full Response Data: $data');
      log('🔍 Response Type: ${data.runtimeType}');
      
      // لو الـ response String مباشرة
      if (data is String) {
        log('✅ Response is String: $data');
        return data.isNotEmpty ? data : null;
      }
      
      // لو الـ response Map
      if (data is Map<String, dynamic>) {
        // جرب كل الاحتمالات الممكنة
        final message = data['message']?.toString() ?? 
                       data['error']?.toString() ?? 
                       data['info']?.toString() ??
                       data['msg']?.toString() ??
                       data['errors']?.toString() ??
                       null;
        
        log('✅ Extracted Message from Map: $message');
        return message;
      }
      
      return null;
    } catch (e) {
      log('❌ Error extracting message: $e');
      return null;
    }
  }

  static String _handleUnknownError(DioException error) {
    final message = error.message ?? '';
    
    log('🔍 Unknown Error Message: $message');
    
    if (message.contains('SocketException') || 
        message.contains('Network is unreachable') ||
        message.contains('Failed host lookup')) {
      return ApiErrorsConstants.noInternetError;
    }
    
    return ApiErrorsConstants.networkError;
  }
}