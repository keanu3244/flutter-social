/// 图片上传接口返回的业务数据
class UploadImageResponseData {
  UploadImageResponseData({
    this.data,
    this.dmError,
    this.errorMsg,
    this.url,
    this.watermarkUrl,
    this.etag,
    this.response,
    this.msg,
    this.message,
  });

  final String? data;
  final int? dmError;
  final String? errorMsg;
  final String? url;
  final String? watermarkUrl;
  final String? etag;
  final dynamic response;
  final String? msg;
  final String? message;

  factory UploadImageResponseData.fromJson(dynamic json) {
    if (json is Map<String, dynamic>) {
      return UploadImageResponseData(
        data: json['data'] as String?,
        url: json['url'] as String?,
        watermarkUrl: json['watermark_url'] as String?,
        etag: json['etag'] as String?,
        response: json['response'],
        msg: json['msg'] as String?,
        dmError: (json['dm_error'] as num?)?.toInt(),
        message: json['message'] as String?,
      );
    }
    return UploadImageResponseData(url: json?.toString());
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data,
      'dm_error': dmError,
      'error_msg': errorMsg,
      'url': url,
      'watermark_url': watermarkUrl,
      'etag': etag,
      'response': response,
      'msg': msg,
      'message': message,
    };
  }

  @override
  String toString() {
    return 'UploadImageResponseData(url: $url, watermarkUrl: $watermarkUrl, etag: $etag, msg: $msg, dmError: $dmError, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! UploadImageResponseData) return false;
    return other.url == url &&
        other.watermarkUrl == watermarkUrl &&
        other.etag == etag &&
        other.response == response &&
        other.msg == msg &&
        other.data == data &&
        other.dmError == dmError &&
        other.errorMsg == errorMsg &&
        other.message == message;
  }

  @override
  int get hashCode {
    return Object.hash(
      url,
      watermarkUrl,
      etag,
      response,
      msg,
      message,
      data,
      dmError,
      errorMsg,
    );
  }
}
