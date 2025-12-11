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
    // 根据 data 是否有值来判断是否解析
    T? parsedData;
    if (rawData != null) {
      if (fromJsonT != null) {
        parsedData = fromJsonT(rawData);
      } else if (rawData is T) {
        parsedData = rawData;
      }
    }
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
