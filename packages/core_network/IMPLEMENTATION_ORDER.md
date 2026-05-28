# Core Network Package — Implementation Order

## Phase 1 — Foundation Setup

### Goal
Build the base networking infrastructure.

### Implement

1. `network_config.dart`
   - Base URL
   - Timeout
   - Logger toggle

2. `dio_factory.dart`
   - Create Dio instance
   - Configure BaseOptions
   - Attach interceptors

3. `api_client.dart`
   - GET
   - POST
   - PUT
   - DELETE
   - PATCH
   - Multipart upload support

4. `core_network.dart`
   - Public exports
   - Initialization entrypoint

---

# Phase 2 — Token & Auth Utilities

### Goal
Handle token storage and auth state.

### Implement

5. `token_model.dart`
   - accessToken
   - refreshToken

6. `token_storage.dart`
   - Abstract storage contract

7. `secure_token_storage.dart`
   - flutter_secure_storage implementation

8. `auth_service.dart`
   - saveTokens()
   - getAccessToken()
   - getRefreshToken()
   - logout()
   - isLoggedIn()

---

# Phase 3 — Interceptors

### Goal
Automate authentication and logging.

### Implement

9. `auth_interceptor.dart`
   - Attach Bearer token automatically

10. `logger_interceptor.dart`
   - Request logging
   - Response logging
   - Error logging
   - Disable in release mode

---

# Phase 4 — Refresh Token Handling

### Goal
Auto refresh expired tokens.

### Implement

11. `auth_handler.dart`
   - Abstract refresh token contract

12. `refresh_interceptor.dart`
   - Handle 401
   - Refresh token
   - Retry original request
   - Logout on refresh failure
   - Prevent multiple simultaneous refresh calls

---

# Phase 5 — Error Handling

### Goal
Centralized API error management.

### Implement

13. `app_exception.dart`
   - NetworkException
   - UnauthorizedException
   - ServerException
   - UnknownException

14. `failure.dart`
   - Failure models

15. `error_mapper.dart`
   - Map DioException → Failure

---

# Phase 6 — Advanced Networking Features

### Goal
Improve robustness and scalability.

### Implement

16. Retry mechanism
17. Request cancellation
18. Internet connectivity checks
19. Request timeout handling
20. Generic API response parser

---

# Phase 7 — SDK Polishing

### Goal
Prepare package for production usage.

### Implement

21. Public exports cleanup
22. Documentation
23. README examples
24. Example app
25. Unit tests
26. API documentation comments

---

# Phase 8 — GitHub & Versioning

### Goal
Make package reusable across apps.

### Implement

27. GitHub repository setup
28. Semantic versioning
29. Git tags

Example:

```yaml
dependencies:
  core_network:
    git:
      url: https://github.com/yourname/flutter_foundation_sdk.git
      ref: v1.0.0
      path: packages/core_network