import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class ApiResposne<T> {
  final bool success;
  final String message;
  final T data;

  ApiResposne({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ApiResposne.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    return ApiResposne(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: fromJsonT(json['data']),
    );
  }
}
