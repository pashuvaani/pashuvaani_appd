import 'dart:async';

class ApiResponse<T> {
  final bool isSuccess;
  final T? data;
  final String? errorMessage;
  final int statusCode;

  ApiResponse({
    required this.isSuccess,
    this.data,
    this.errorMessage,
    this.statusCode = 200,
  });

  factory ApiResponse.success(T data) {
    return ApiResponse(isSuccess: true, data: data, statusCode: 200);
  }

  factory ApiResponse.error(String message, {int statusCode = 400}) {
    return ApiResponse(isSuccess: false, errorMessage: message, statusCode: statusCode);
  }
}

class ApiClient {
  static const String baseUrl = 'https://api.pashuvaani.com/v1';

  // Base HTTP client simulator for AWS / Backend integration
  Future<ApiResponse<Map<String, dynamic>>> get(String endpoint) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return ApiResponse.success({'status': 'ok', 'endpoint': endpoint});
  }

  Future<ApiResponse<Map<String, dynamic>>> post(String endpoint, Map<String, dynamic> body) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return ApiResponse.success({'status': 'created', 'data': body});
  }
}
