abstract class TokenStorage {
  Future<void> saveAccessToken(
    String accessToken,
  );

  Future<void> saveRefreshToken(
    String refreshToken,
  );

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<void> clearTokens();
}