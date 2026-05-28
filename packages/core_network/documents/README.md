# Core Network Package Documentation

## Overview

The **core_network** package is a reusable networking foundation for Flutter applications. It provides a robust and extensible networking layer built on top of [Dio](https://pub.dev/packages/dio), a powerful HTTP client for Dart.

## Package Version

- **Current Version**: 0.0.1
- **SDK Requirement**: Dart 3.0.0+

## Features

### Phase 1 - Foundation Setup ✅
- **Network Configuration**: Base URL, timeout, and logger settings management
- **Dio Factory**: Centralized Dio instance creation with pre-configured BaseOptions
- **API Client**: HTTP methods support (GET, POST, PUT, DELETE, PATCH)
- **Multipart Upload**: Built-in support for file uploads

### Phase 2 - Token & Auth Utilities (Planned)
- Token model and storage abstraction
- Secure token persistence using flutter_secure_storage
- Auth service for token management
- Login/logout functionality

### Phase 3 - Interceptors (Planned)
- Automatic Bearer token attachment
- Request/response logging with pretty_dio_logger
- Environment-aware logging (disabled in release mode)

### Phase 4 - Refresh Token Handling (Planned)
- Automatic token refresh on 401 responses
- Retry mechanism for failed requests
- Prevention of multiple simultaneous refresh calls

### Phase 5 - Error Handling (Planned)
- Centralized API error management
- Custom error models and exceptions

## Dependencies

### Core
- `flutter: sdk`
- `dio: ^5.8.0+1` - HTTP client
- `flutter_secure_storage: ^9.2.4` - Secure token storage
- `pretty_dio_logger: ^1.4.0` - Request/response logging

### Development
- `flutter_test: sdk`
- `flutter_lints: ^5.0.0`

## Project Structure

```
packages/core_network/
├── lib/
│   ├── core_network.dart          # Main export file
│   └── src/
│       └── client/
│           ├── api_client.dart    # HTTP methods (GET, POST, etc.)
│           ├── dio_factory.dart   # Dio instance creation
│           └── network_config.dart# Configuration management
├── test/
│   └── core_network_test.dart
├── documents/
│   ├── README.md                  # This file
│   └── agent.md                   # Development agent guide
├── pubspec.yaml
├── analysis_options.yaml
└── IMPLEMENTATION_ORDER.md        # Detailed implementation roadmap
```

## Getting Started

### 1. Configuration

Initialize the network configuration with your API details:

```dart
import 'package:core_network/core_network.dart';

void main() {
  // Configure the network layer
  final networkConfig = NetworkConfig(
    baseUrl: 'https://api.example.com',
    connectTimeout: Duration(seconds: 30),
    receiveTimeout: Duration(seconds: 30),
    enableLogger: true,
  );
  
  runApp(MyApp());
}
```

### 2. Making Requests

Use the ApiClient for HTTP operations:

```dart
import 'package:core_network/core_network.dart';

class UserRepository {
  final ApiClient _apiClient;

  UserRepository(this._apiClient);

  // GET request
  Future<User> getUser(String id) async {
    final response = await _apiClient.get('/users/$id');
    return User.fromJson(response.data);
  }

  // POST request
  Future<User> createUser(String name, String email) async {
    final response = await _apiClient.post(
      '/users',
      data: {'name': name, 'email': email},
    );
    return User.fromJson(response.data);
  }

  // PUT request
  Future<User> updateUser(String id, User user) async {
    final response = await _apiClient.put(
      '/users/$id',
      data: user.toJson(),
    );
    return User.fromJson(response.data);
  }

  // DELETE request
  Future<void> deleteUser(String id) async {
    await _apiClient.delete('/users/$id');
  }

  // File upload
  Future<void> uploadProfilePicture(String userId, File imageFile) async {
    await _apiClient.multipartUpload(
      '/users/$userId/profile-picture',
      imageFile,
      fieldName: 'image',
    );
  }
}
```

## Implementation Roadmap

The package follows a phased implementation approach. See [IMPLEMENTATION_ORDER.md](../IMPLEMENTATION_ORDER.md) for detailed tasks and milestones.

### Current Phase
Currently implementing **Phase 1 - Foundation Setup**:
- ✅ NetworkConfig
- ✅ DioFactory
- ✅ ApiClient (basic HTTP methods)
- ✅ Core exports

### Upcoming Phases
- **Phase 2**: Token management and authentication
- **Phase 3**: Interceptors and logging
- **Phase 4**: Automatic token refresh
- **Phase 5**: Centralized error handling

## Architecture

### NetworkConfig
Manages all network configuration parameters:
- Base URL for API endpoints
- Connection and receive timeouts
- Logger toggle for debugging

### DioFactory
Creates and configures the Dio HTTP client with:
- Base options (timeout, headers, etc.)
- Interceptor chain setup
- Logger configuration

### ApiClient
Provides high-level HTTP operations:
- Request/response handling
- Error management
- File upload support
- Type-safe method signatures

## Testing

Run unit and widget tests:

```bash
flutter test
```

## Contributing

When contributing to this package:
1. Follow the implementation order in [IMPLEMENTATION_ORDER.md](../IMPLEMENTATION_ORDER.md)
2. Add unit tests for new features
3. Update documentation
4. Run `flutter analyze` and ensure no issues
5. Format code with `dart format`

## Changelog

For version history and updates, see [CHANGELOG.md](../CHANGELOG.md).

## License

This package is licensed under the MIT License. See [LICENSE](../LICENSE) for details.

## Support

For issues, feature requests, or questions:
1. Check the existing documentation
2. Review [IMPLEMENTATION_ORDER.md](../IMPLEMENTATION_ORDER.md) for planned features
3. Open an issue with detailed information

---

**Last Updated**: May 28, 2026
**Package Status**: Active Development (Phase 1)
