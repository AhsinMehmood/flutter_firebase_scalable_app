# Flutter Firebase Scalable App

A production-ready, enterprise-grade Flutter application demonstrating Clean Architecture, Bloc state management, and multi-flavor support.

## 🏗 Architecture Overview

This project follows **Clean Architecture** principles with a **feature-first** organization:

- **Presentation**: UI, Blocs, and Cubits. No business logic or direct data access.
- **Domain**: Pure business logic, Entities, UseCases, and Repository Interfaces. No dependencies on external libraries.
- **Data**: Repository implementations, Data Sources (Firebase, APIs), and Models (DTOs). Handles Entity ↔ Model mapping.

## 🔄 State Management

- **flutter_bloc**: Used for all state management.
- **Bloc**: Used for complex, event-driven flows like `AuthBloc` (Authentication and App Initialization).
- **Cubit**: Used for simpler UI states or data management like `ThemeCubit` (Theme switching).
- **Global BlocObserver**: `AppBlocObserver` logs every state transition, event, and error for superior debugging.

## 🎨 Theme Management

- Centralized in `lib/core/utils/app_theme.dart`.
- Supports **Light** and **Dark** modes out of the box.
- Primary Brand Color: **Enterprise Red** (`0xFFD32F2F`).
- Managed via `ThemeCubit` with persistence using `SharedPreferences`.

## 🌍 Environment & Flavors

The app supports multiple environments (Dev, Staging, Prod):
- Centralized loader: `AppConfig`.
- Configuration set at the entry point (`main.dart`).
- Supports flavor-specific API endpoints and app names.

## 🧱 Dependency Injection

- Powered by **GetIt** and **Injectable**.
- Automatic service discovery and registration.
- Modular registration in `lib/core/config/injection.dart`.

## 🚀 Feature Highlights

### 🔐 Authentication
- **Multi-Provider**: Supports Email/Password and Google Sign-In.
- **Auto-Login**: Handles authentication state persistence and auto-routing.
- **Secure Storage**: Credentials managed via Firebase Auth.

### 🔔 Notifications (FCM)
- **Real-time Updates**: Integrated with Firebase Cloud Messaging.
- **Permission Handling**: Automated request flow for iOS and Android.
- **Background Support**: Handles notifications even when the app is closed.
- **Custom Data**: Supports rich notification payloads for deep linking.

### ⚙️ Settings & Profile
- **Cloud Persistence**: User profiles synchronized with **Cloud Firestore**.
- **Dynamic Theming**: Instant toggle between Light and Dark modes.
- **Profile Editing**: Real-time updates to user display names and bios.

## 🚀 Scalability Considerations

1. **Feature-First Structure**: New features can be added without affecting existing ones.
2. **Dependency Inversion**: UI depends on abstractions (Interfaces), making it easy to swap Firebase for a REST API or another service.
3. **Functional Error Handling**: Using `dartz` (`Either<Failure, Type>`) ensures errors are handled explicitly at the call site.
4. **Strong Typing**: Null safety and explicit models prevent runtime crashes.

## 🧪 Testing Strategy

- **Unit Tests**: Domain UseCases and Repositories (using `mocktail`).
- **Bloc Tests**: `bloc_test` ensures state transitions are correct for every event.
- **Widget Tests**: Key UI components (Auth flow) tested in isolation.

---

## 🛠 Setup Instructions

1.  **Clone the Repo**
2.  **Add Firebase Configs**: 
    - Place `google-services.json` in `android/app/`.
    - Place `GoogleService-Info.plist` in `ios/Runner/`.
3.  **Install Dependencies**: `flutter pub get`.
4.  **Run Code Generation**: `flutter pub run build_runner build`.
5.  **Run with Flavor**: `flutter run --flavor dev`. (Note: Flavors need to be configured in native files for real device runs).
