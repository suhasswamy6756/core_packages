import 'package:core_network/src/auth/auth_service.dart';
import 'package:core_network/src/interceptors/auth_interceptors.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'network_config.dart';

class DioFactory {
  static Dio create({
    required NetworkConfig config,
    required AuthService authService,
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: config.baseUrl,
        connectTimeout: config.connectTimeout,
        receiveTimeout: config.receiveTimeout,
        sendTimeout: config.sendTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

     dio.interceptors.add(
      AuthInterceptor(
        authService: authService,
      ),
    );

    /// Logger
    if (config.enableLogger && kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 120,
        ),
      );
    }

    return dio;
  }
}