// ignore_for_file: avoid_shadowing_type_parameters

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart';



class Data<T> {
  final int statusCode;
  final String message;
  final T? data;

  bool get isSuccess => statusCode == HttpStatus.ok;

  const Data({
    this.message = 'Data not found',
    this.data,
    this.statusCode = 204,
  });

  factory Data.fromResponse(Response response) {
    final data = json.decode(response.body);

    return Data(
      statusCode: response.statusCode,
      message: response.reasonPhrase ?? 'Data retrieved',
      data: data,
    );
  }

  /// factory constructor to handles exceptions
  factory Data.fromException(Object exception) {
    if (exception is SocketException) {
      return Data(
        statusCode: exception.osError!.errorCode,
        message: exception.osError!.message,
      );
    } else if (exception is TimeoutException) {
      return Data(
        statusCode: HttpStatus.requestTimeout,
        message: exception.message!,
      );
    }
    return Data(statusCode: 000, message: exception.toString());
  }

  factory Data.error({String message = '', int? statusCode}) {
    return Data(message: message, statusCode: statusCode ?? 500);
  }

  factory Data.success({required T data, String message = 'Success', int statusCode = 200}) {
    return Data(message: message, data: data, statusCode: statusCode);
  }

  /// Method to map [Data] model into json
  Map<String, dynamic> toJson() {
    return {'status': statusCode, 'message': message, 'data': data};
  }

  /// Copy with existing data
  Data<T> copyWith({int? statusCode, String? message, T? data}) => Data<T>(
        data: data ?? this.data,
        message: message ?? this.message,
        statusCode: statusCode ?? this.statusCode,
      );
}
