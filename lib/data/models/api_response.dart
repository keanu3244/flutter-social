class ApiResponse<T> {
  final int dmError;
  final String errorMsg;
  final T? data;

  ApiResponse({
    required this.dmError,
    required this.errorMsg,
    this.data,
  });

  bool get isSuccess => dmError == 0;
  bool get isError => dmError != 0;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json, 
    T Function(dynamic)? fromJsonT,
  ) {
    return ApiResponse<T>(
      dmError: json['dm_error'] ?? 0,
      errorMsg: json['error_msg'] ?? '',
      data: json['data'] != null && fromJsonT != null 
          ? fromJsonT(json['data']) 
          : json['data'] as T?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dm_error': dmError,
      'error_msg': errorMsg,
      'data': data,
    };
  }

  @override
  String toString() {
    return 'ApiResponse{dmError: $dmError, errorMsg: $errorMsg, data: $data}';
  }
}