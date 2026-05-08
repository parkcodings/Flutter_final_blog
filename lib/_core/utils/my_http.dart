import 'package:dio/dio.dart';

final dio = Dio(
  BaseOptions(
    baseUrl: "http://192.168.0.47:8080",
    contentType: "application/json; charset=utf-8",
    validateStatus: (status) => true,
  ),
);
