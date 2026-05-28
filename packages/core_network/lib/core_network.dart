library core_network;

export 'src/client/api_client.dart';
export 'src/client/network_config.dart';


import 'package:dio/dio.dart';

import 'src/client/api_client.dart';
import 'src/client/dio_factory.dart';
import 'src/client/network_config.dart';

class CoreNetwork {
  static late Dio dio;

  static late ApiClient client;

  static Future<void> initialize({
    required NetworkConfig config,
  }) async {
    dio = DioFactory.create(
      config: config,
    );

    client = ApiClient(dio);
  }
}
