# Core Network Package - Development Agent Guide

## Overview

This document provides guidance for development agents working on the core_network package. It outlines the architecture, development workflow, and implementation details.

## Package Identity

- **Package Name**: core_network
- **Purpose**: Reusable networking foundation for Flutter applications
- **Version**: 0.0.1
- **Status**: Active Development (Phase 1)
- **Location**: `packages/core_network/`

## Development Workflow

### Before Starting Work

1. **Review Implementation Order**
   - Check [IMPLEMENTATION_ORDER.md](../IMPLEMENTATION_ORDER.md) for the current phase
   - Understand which tasks are in progress and which are planned
   - Verify you're working on the next priority item

2. **Understand Current Phase**
   - Phase 1 (Foundation Setup) is currently active
   - Components: NetworkConfig, DioFactory, ApiClient, core_network.dart exports

3. **Read Package Context**
   - Understand the pubspec.yaml dependencies
   - Review existing code in `lib/src/client/`
   - Check IMPLEMENTATION_ORDER.md for detailed specifications

### Code Organization

```
lib/
├── core_network.dart              # Main export file (public API)
└── src/
    └── client/
        ├── api_client.dart        # HTTP methods implementation
        ├── dio_factory.dart       # Dio instance creation
        └── network_config.dart    # Configuration management
```

**Key Principle**: Keep public API in `core_network.dart` exports, implementation details in `src/` folder.

## Current Implementation Status

### Phase 1 - Foundation Setup

#### ✅ Completed
1. **network_config.dart**
   - Models: BaseUrl, timeout settings, logger toggle
   - Responsibility: Configuration data holder

2. **dio_factory.dart**
   - Creates Dio instances with BaseOptions
   - Configures timeout values
   - Attaches interceptors as needed

3. **api_client.dart**
   - HTTP methods: GET, POST, PUT, DELETE, PATCH
   - Multipart upload support
   - Takes DioFactory instance

4. **core_network.dart**
   - Exports public API
   - Single initialization entry point

### Next Steps in Phase 1 (if any)
- Unit tests in `test/core_network_test.dart`
- Error handling refinements
- Documentation examples

## Implementation Guidelines

### 1. Following Dart/Flutter Best Practices

- **Null Safety**: Use null-coalescing operators and late initialization
- **Const Constructors**: Use `const` for immutable classes
- **Type Safety**: Avoid `dynamic`, use proper typing
- **Naming**: Follow Dart naming conventions (camelCase for variables, PascalCase for classes)

### 2. Package Dependencies

**Use these dependencies** (already in pubspec.yaml):
- `dio: ^5.8.0+1` - HTTP client library
- `flutter_secure_storage: ^9.2.4` - Token storage (Phase 2+)
- `pretty_dio_logger: ^1.4.0` - Logging (Phase 3+)

**Do not add** new dependencies without approval from the project lead.

### 3. Error Handling

Current approach (Phase 1):
- Let Dio exceptions propagate
- Document which exceptions are expected

Future approach (Phase 5):
- Wrap errors in custom exception models
- Provide type-safe error handling

### 4. Testing Requirements

**Every feature must have tests**:
- Unit tests in `test/`
- Test file naming: `test/<feature>_test.dart`
- Use `flutter_test` for testing
- Mock Dio client for API tests

Example test structure:
```dart
void main() {
  group('ApiClient', () {
    late ApiClient apiClient;
    late MockDio mockDio;

    setUp(() {
      mockDio = MockDio();
      apiClient = ApiClient(mockDio);
    });

    test('GET request should call dio.get', () async {
      // Arrange
      when(mockDio.get('/test')).thenAnswer(
        (_) async => Response(statusCode: 200, data: {})
      );

      // Act
      final result = await apiClient.get('/test');

      // Assert
      expect(result.statusCode, 200);
      verify(mockDio.get('/test')).called(1);
    });
  });
}
```

## Phase Implementation Order

### When Starting a New Phase

1. Read the phase goals in IMPLEMENTATION_ORDER.md
2. Implement tasks in listed order
3. Add unit tests for each task
4. Update this agent guide if needed
5. Mark tasks as complete

### Phase Transitions

- Don't skip ahead to later phases
- Ensure current phase is complete before moving on
- Update version number when phase completes

## Key Architecture Decisions

### 1. Separation of Concerns
- **NetworkConfig**: Data holder only, no behavior
- **DioFactory**: Instance creation only
- **ApiClient**: High-level HTTP interface
- **Future Interceptors**: Specialized behavior (auth, logging, etc.)

### 2. Constructor Injection
All classes accept dependencies via constructor:
```dart
class ApiClient {
  final Dio _dio;
  ApiClient(this._dio);
}
```
Benefits:
- Easy to mock for testing
- Decoupled from implementation details
- Flexible configuration

### 3. Method Signatures
HTTP methods return `Future<Response<dynamic>>` from Dio:
```dart
Future<Response<T>> get<T>(String path, /* options */) async {
  return await _dio.get<T>(path);
}
```

## Common Tasks

### Adding a New HTTP Method

1. Add to `api_client.dart`:
```dart
Future<Response<T>> patch<T>(
  String path, {
  data,
  options,
}) async {
  return await _dio.patch<T>(path, data: data, options: options);
}
```

2. Add tests in `test/core_network_test.dart`
3. Update exports in `core_network.dart` if needed
4. Document in `documents/README.md`

### Adding Configuration Option

1. Add property to `NetworkConfig` class
2. Pass through `DioFactory.create(config)`
3. Apply in Dio BaseOptions
4. Add tests
5. Update README documentation

### Fixing a Bug

1. Write a test that reproduces the bug
2. Fix the bug in the implementation
3. Verify test now passes
4. Add to CHANGELOG.md
5. Update version number

## Code Review Checklist

Before submitting code for review:

- [ ] Code follows Dart style guide
- [ ] All new features have unit tests
- [ ] No console warnings or errors (`flutter analyze`)
- [ ] Code is properly formatted (`dart format`)
- [ ] Documentation is updated
- [ ] No breaking changes to public API (or version bumped)
- [ ] CHANGELOG.md is updated
- [ ] Test coverage is adequate

## Common Issues & Solutions

### Issue: Import conflicts
**Solution**: Use explicit imports or alias conflicting names
```dart
import 'package:dio/dio.dart' as dio;
```

### Issue: Timeout errors in tests
**Solution**: Increase timeout or mock the Dio client
```dart
test('request', () async {
  // ...
}, timeout: Timeout(Duration(seconds: 10)));
```

### Issue: Type inference problems
**Solution**: Explicitly specify generic types
```dart
final response = await apiClient.get<Map<String, dynamic>>('/users');
```

## Debugging Tips

### Enable Dio Logging
```dart
final networkConfig = NetworkConfig(
  baseUrl: 'https://api.example.com',
  enableLogger: true, // Enables pretty_dio_logger
);
```

### Check Interceptor Order
DioFactory attaches interceptors in this order:
1. Logger interceptor (if enabled)
2. Auth interceptor (Phase 3+)
3. Refresh token interceptor (Phase 4+)

### Common Error Messages
- **"DioException"**: Network error - check URL, timeout, or server status
- **"SocketException"**: Connection error - verify network connectivity
- **"Type error in response parsing"**: Response type mismatch - verify API contract

## Resources

- **Dio Documentation**: https://pub.dev/packages/dio
- **Dart Null Safety**: https://dart.dev/null-safety
- **Flutter Testing**: https://flutter.dev/docs/testing
- **Package Publishing**: https://dart.dev/tools/pub/publishing

## Communication

For questions or clarifications:
1. Check existing code and comments
2. Review IMPLEMENTATION_ORDER.md
3. Read this guide thoroughly
4. Ask for clarification with specific context

## Phase Checklist Template

When completing a phase, verify:

```markdown
### Phase X Completion Checklist
- [ ] All tasks from IMPLEMENTATION_ORDER.md completed
- [ ] Unit tests written and passing
- [ ] Code reviewed and approved
- [ ] Documentation updated
- [ ] CHANGELOG.md updated
- [ ] Version number bumped in pubspec.yaml
- [ ] README.md updated with new features
- [ ] No breaking changes or documented migration guide
```

---

**Last Updated**: May 28, 2026
**Created For**: Development Agents and Team Members
**Current Focus**: Phase 1 - Foundation Setup
