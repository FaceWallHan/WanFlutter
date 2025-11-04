class DataResponse<T> {
  final T? data;
  final int errorCode;
  final String errorMsg;

  DataResponse(
      {required this.data, required this.errorCode, required this.errorMsg});

  /// 反序列化（fromJson）
  factory DataResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    return DataResponse<T>(
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      errorCode: json['errorCode'] ?? 0,
      errorMsg: json['errorMsg'] ?? '',
    );
  }

  /// 序列化（toJson）
  Map<String, dynamic> toJson(Object Function(T value) toJsonT) {
    return {
      'data': data != null ? toJsonT(data as T) : null,
      'errorCode': errorCode,
      'errorMsg': errorMsg,
    };
  }
}

class ListResponse<T> {
  final List<T>? data;
  final int errorCode;
  final String errorMsg;

  ListResponse(
      {required this.data, required this.errorCode, required this.errorMsg});

  /// 反序列化：传入一个函数 fromJsonT 来解析单个 T
  factory ListResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    final list = json['data'] as List?;
    return ListResponse<T>(
      data: list?.map((e) => fromJsonT(e)).toList(),
      errorCode: json['errorCode'] ?? 0,
      errorMsg: json['errorMsg'] ?? '',
    );
  }

  /// 序列化：传入一个函数 toJsonT 来序列化单个 T
  Map<String, dynamic> toJson(Object Function(T value) toJsonT) {
    return {
      'data': data?.map((e) => toJsonT(e)).toList(),
      'errorCode': errorCode,
      'errorMsg': errorMsg,
    };
  }
}
