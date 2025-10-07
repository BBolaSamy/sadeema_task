# Login JSON Implementation

## Overview
The login feature has been updated to send the exact JSON structure required by the API, including proper device information and FCM tokens.

## JSON Structure
The login request will send the following JSON format:

```json
{
  "email_or_phone": "01029535630",
  "password": "123456",
  "type": "child",
  "noti_id": "fcm_token_from_firebase",
  "mobile_id": "device_unique_identifier",
  "mobile_type": "apk"
}
```

## Field Details

### `email_or_phone`
- **Type**: String
- **Description**: User's phone number or email
- **Example**: `"01029535630"`

### `password`
- **Type**: String
- **Description**: User's password
- **Example**: `"123456"`

### `type`
- **Type**: String
- **Description**: User type (always "child" for this app)
- **Example**: `"child"`

### `noti_id`
- **Type**: String
- **Description**: FCM (Firebase Cloud Messaging) token for push notifications
- **Source**: Retrieved from Firebase Messaging service
- **Example**: `"fcm_token_android_123456789"`

### `mobile_id`
- **Type**: String
- **Description**: Unique device identifier
- **Android**: Android device ID from `DeviceInfoPlugin.androidInfo.id`
- **iOS**: iOS identifier for vendor from `DeviceInfoPlugin.iosInfo.identifierForVendor`
- **Example**: `"android_device_id_abc123"`

### `mobile_type`
- **Type**: String
- **Description**: Platform type
- **Android**: `"apk"`
- **iOS**: `"ios"`
- **Example**: `"apk"`

## Implementation Details

### Services Added

1. **DeviceInfoService** (`lib/core/services/device_info_service.dart`)
   - Retrieves device information using `device_info_plus`
   - Returns platform-specific device ID and type
   - Handles both Android and iOS platforms

2. **FcmService** (`lib/core/services/fcm_service.dart`)
   - Manages Firebase Cloud Messaging
   - Retrieves FCM tokens for push notifications
   - Handles permission requests

### Updated Components

1. **LoginBloc** (`lib/features/auth/presentation/bloc/login_bloc.dart`)
   - Now uses `DeviceInfoService` and `FcmService`
   - Automatically retrieves device info and FCM token during login
   - Sends real device data instead of hardcoded values

2. **Dependency Injection** (`lib/di/injection.dart`)
   - Added registration for new services
   - Updated LoginBloc registration with new dependencies

3. **Main App** (`lib/main.dart`)
   - Added Firebase initialization
   - Graceful fallback if Firebase fails to initialize

## Platform-Specific Behavior

### Android
```json
{
  "email_or_phone": "01029535630",
  "password": "123456",
  "type": "child",
  "noti_id": "fcm_token_android_123456789",
  "mobile_id": "android_device_id_abc123",
  "mobile_type": "apk"
}
```

### iOS
```json
{
  "email_or_phone": "01029535630",
  "password": "123456",
  "type": "child",
  "noti_id": "fcm_token_ios_987654321",
  "mobile_id": "ios_device_id_xyz789",
  "mobile_type": "ios"
}
```

## Testing

### JSON Structure Tests
- `test/features/auth/data/dto/login_request_json_test.dart`
- Verifies correct JSON serialization
- Tests both Android and iOS formats

### Bloc Tests
- `test/features/auth/presentation/login_bloc_test.dart`
- Tests device info and FCM token integration
- Verifies proper service calls

### Device Info Tests
- `test/core/services/device_info_service_test.dart`
- Tests platform-specific device info retrieval
- Mocks device info plugin responses

## Dependencies Added

```yaml
dependencies:
  firebase_core: ^3.6.0
  firebase_messaging: ^15.1.3
  device_info_plus: ^10.1.0
  package_info_plus: ^8.1.1
  uuid: ^4.5.1
```

## Usage Example

```dart
// The login will automatically send the correct JSON
final loginBloc = context.read<LoginBloc>();
loginBloc.add(const PhoneChanged('01029535630'));
loginBloc.add(const PasswordChanged('123456'));
loginBloc.add(const LoginSubmitted());

// This will send:
// {
//   "email_or_phone": "01029535630",
//   "password": "123456",
//   "type": "child",
//   "noti_id": "actual_fcm_token",
//   "mobile_id": "actual_device_id",
//   "mobile_type": "apk" // or "ios"
// }
```

## Error Handling

- If Firebase initialization fails, the app continues to work
- If FCM token retrieval fails, a fallback token is used
- If device info retrieval fails, an error is shown to the user
- All errors are properly logged and handled gracefully

## Firebase Setup Required

To use FCM tokens, you need to:
1. Add Firebase project configuration
2. Update `firebase_options.dart` with your project details
3. Add platform-specific Firebase configuration files

The app will work without Firebase, but FCM tokens will be fallback values.
