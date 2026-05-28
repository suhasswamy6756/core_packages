import '../storage/token_storage.dart';
import 'token_model.dart';

class AuthService {
  final TokenStorage tokenStorage;

  AuthService({
    required this.tokenStorage,
  });

  Future<void> saveTokens(
    TokenModel token,
  ) async {
    await tokenStorage.saveAccessToken(
      token.accessToken,
    );

    await tokenStorage.saveRefreshToken(
      token.refreshToken,
    );
  }

  Future<String?> getAccessToken() async {
    return tokenStorage.getAccessToken();
  }

  Future<String?> getRefreshToken() async {
    return tokenStorage.getRefreshToken();
  }

  Future<bool> isLoggedIn() async {
    final token = await getAccessToken();

    return token != null;
  }

  Future<void> logout() async {
    await tokenStorage.clearTokens();
  }
}