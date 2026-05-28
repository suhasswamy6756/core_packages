import 'package:dio/dio.dart';

import '../auth/auth_service.dart';

class AuthInterceptor extends Interceptor {
  final AuthService authService;

  AuthInterceptor({
    required this.authService,
  });

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final accessToken =
        await authService.getAccessToken();

    if (accessToken != null) {
      options.headers['Authorization'] =
          'Bearer $accessToken';
    }

    handler.next(options);
  }
}