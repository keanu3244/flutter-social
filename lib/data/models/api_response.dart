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
    final int dmError = json['dm_error'] ?? 0;
    final rawData = json['data'];
    // 当业务错误（dm_error != 0）时，不解析 data 字段，避免因 data 为 null 导致转换失败
    // 这样可以保证 ensureSuccess() 能正确抛出 ServerException
    final T? parsedData = (dmError == 0 && fromJsonT != null)
        ? fromJsonT(rawData)
        : (rawData as T?);
    return ApiResponse<T>(
      dmError: dmError,
      errorMsg: json['error_msg'] ?? '',
      data: parsedData,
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
