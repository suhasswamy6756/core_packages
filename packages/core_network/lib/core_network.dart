library core_network;

export 'src/client/api_client.dart';
export 'src/client/network_config.dart';


import 'package:core_network/src/auth/auth_service.dart';
import 'package:core_network/src/storage/secure_token_storage.dart';
import 'package:dio/dio.dart';

import 'src/client/api_client.dart';
import 'src/client/dio_factory.dart';
import 'src/client/network_config.dart';

class CoreNetwork {
  static late Dio dio;

  static late ApiClient client;

  static late AuthService authService;

  static Future<void> initialize({
    required NetworkConfig config,
  }) async {
    final tokenStorage = SecureTokenStorage();
    authService = AuthService(
      tokenStorage: tokenStorage,
    );
    dio = DioFactory.create(
      config: config, authService: authService,
      
    );

    client = ApiClient(dio);
  }
}
