class ApiResponse<T> {
  final int dmError;
  final String errorMsg;
  final T? data;

  ApiResponse({required this.dmError, required this.errorMsg, this.data});

  bool get isSuccess => dmError == 0;
  bool get isError => dmError != 0;

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    final rawData = json['data'];
    return ApiResponse<T>(
      dmError: json['dm_error'] ?? 0,
      errorMsg: json['error_msg'] ?? '',
      // 始终调用 fromJsonT（如果提供），让它自己处理 null/空列表情况
      data: fromJsonT != null ? fromJsonT(rawData) : rawData as T?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'dm_error': dmError, 'error_msg': errorMsg, 'data': data};
  }

  @override
  String toString() {
    return 'ApiResponse{dmError: $dmError, errorMsg: $errorMsg, data: $data}';
  }
}
