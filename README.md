# sadeema_task

A new Flutter project.

## Setup

1. Flutter 3.24+ and Dart 3.8+
2. Run:

```
flutter pub get
```

## Download APK

📱 **Ready to test?** Download the latest APK build:

[**Download APK**](https://drive.google.com/file/d/1B_UwTptlrRycAnBDcD91lB5EmEnwZDET/view?usp=sharing)

## Architecture

Clean Architecture with MVVM using BLoC. Layers: presentation → domain → data. Networking via Dio with auth/logging/retry. DI via get_it.

## Run

```
flutter run
```

## Testing

Run all tests with coverage:

```
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html  # optional if lcov installed
```

**Current Coverage: 75.72%** ✅ (Exceeds 70% requirement)

The test suite includes:

### Unit Tests
- **Core utilities**: Either type, Failure types, Theme components
- **Domain entities**: Subject, Question, Choice entities
- **Use cases**: Login use case with success/failure scenarios
- **Repository implementations**: Auth, Subjects, Quiz repositories with error handling

### Bloc Tests
- **LoginBloc**: Success and failure flows
- **SubjectsBloc**: Loading states and error handling
- **QuizBloc**: Question loading and answer handling
- **HierarchyBloc**: System selection and data loading
- **LessonsBloc**: Lesson loading with error scenarios

### Widget Tests
- **Theme components**: SkeletonBox with various configurations
- **App theme**: Material 3 theme validation

### Integration Tests
- **App flow**: Basic app initialization and routing

Integration tests:

```
flutter test integration_test
```


## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
