# Salon Management Application

A modern, highly structured, production-ready Flutter application for Salon Management, designed for scalability, responsiveness, and maintainability. Built following **Feature-First Clean Architecture**, it comes pre-configured with **Cubit (Bloc)** for state management, **AutoRoute** for declarative type-safe routing, and **CoreKit** for UI components, networking, authentication, and security.

---

## 🚀 Tech Stack & Core Libraries

- **State Management**: [flutter_bloc](https://pub.dev/packages/flutter_bloc) / **Cubit** for lightweight and robust state management.
- **Declarative Routing**: [auto_route](https://pub.dev/packages/auto_route) for automated, type-safe navigation, route guards, and deep-linking support.
- **Core Utility Package**: [core_kit](https://pub.dev/packages/core_kit) (`^1.1.4+`) which provides:
  - Responsive screen scaling (`.w`, `.h`, `.sp`, `.r` utilities).
  - Production-ready UI widgets (`CkButton`, `CkText`, `CkTextField`, `CkAppBar`, etc.).
  - Robust networking layer (`CkTransport` based on Dio) with auto-token refresh & request retries.
  - Secure storage wrapper (`CkStorage` using Keychain/Keystore and fallback).
  - Fully integrated Authentication module (`CkAuthService` / `ckAuth`).
- **Dependency Injection**: [get_it](https://pub.dev/packages/get_it) for fast service locator access.
- **Model Serialization**: [json_serializable](https://pub.dev/packages/json_serializable) for automatic code generation of models.

---

## 📁 Project Directory Structure

```text
lib/
├── config/                   # Global Configurations & Setup
│   ├── api/                  # API endpoint declarations
│   ├── bloc/                 # CubitScope, SafeCubit, and helper wrappers
│   ├── color/                # ThemeColor styling & extensions (Dark/Light)
│   ├── core_kit/             # Modular CoreKit configuration files and AppCoreKitConfig
│   ├── dependency/           # GetIt locator configurations (Repositories, Services)
│   ├── route/                # AutoRoute definitions, observers, and navigation guards
│   └── theme/                # Custom ThemeData configurations, fonts, and theme Cubits
│
├── features/                 # Feature-First Modular Architecture
│   ├── auth/                 # Authentication Feature
│   │   ├── entity/           # Auth domain entities (AuthEntity, SignupEntity)
│   │   ├── model/            # Auth data models & serializers (ProfileModel)
│   │   ├── screens/          # Login, Signup, Reset Password screens
│   │   └── widgets/          # Auth dialogs & layouts (OTP, Forget Password, Layout)
│   │
│   ├── home/                 # Home Dashboard Feature
│   │   └── screens/          # Home screen UI
│   │
│   ├── info/                 # App Information Feature (Terms & Privacy Policy)
│   │   ├── cubit/            # Info state & logic (InfoCubit, InfoState)
│   │   ├── repository/       # Info data repository (InfoRepository)
│   │   └── screens/          # Info screen UI
│   │
│   └── splash/               # Splash Feature
│       ├── cubit/            # Splash state & logic (SplashCubit)
│       └── screens/          # Splash screen UI
│
├── gen/                      # Generated assets & resources (flutter_gen)
├── my_app.dart               # Theme setup, MultiBlocProvider setup, and MaterialApp registration
└── main.dart                 # Application entry point
```

---

## 🔧 CoreKit Integration

This application is configured to use [core_kit](https://pub.dev/packages/core_kit) (`^1.1.4+`) from pub.dev.

### 1. Bootstrapping Configurations
`AppCoreKitConfig` extends `CoreKitConfig` and implements all global parameters required for networking, design dimensions, and splash delay:
- **`appbarConfig`**: Standardized default app bar alignments (e.g., center alignment).
- **`designSize`**: Base resolution for responsive scaling (default: `428 x 926`).
- **`ckTransportConfig`**: Base URLs and debug options for API networking.
- **`authConfig`**: Endpoint mappings and login request body mappings, automatically routing between authentication flows.

### 2. Global Authentication Flow
The package auto-manages authentication states dynamically:
- Upon loading, CoreKit checks credentials via `CkAuthService` and invokes handlers defined in `AppCoreKitConfig`:
  - **`onAuthenticated`**: Invoked on success, redirecting to `HomeRoute()`.
  - **`showLogin`**: Invoked if credentials are missing or expired, redirecting to `LoginRoute()`.

---

## 🛣️ Declarative Routing (AutoRoute)

Routes are defined under `lib/config/route/app_router.dart`. Annotating screen classes with `@RoutePage()` compiles them into router definitions automatically.

### Running Code Generation
To generate paths and router mappings, run the build runner command:
```bash
fvm flutter pub run build_runner build --delete-conflicting-outputs
```

### Navigating between screens
Use the global `appRouter` instance to navigate:
```dart
appRouter.push(const LoginRoute()); // Navigate forward
appRouter.replaceAll([const HomeRoute()]); // Clear stack and navigate
```

---

## 📦 State Management Pattern (Cubit)

State management utilizes `SafeCubit` (which prevents emitting states after a controller is disposed) and `CubitScope` to initialize and bind cubits to screen widget lifecycles.

---

## 🎨 Design & Layout Guidelines

- **Theme Extensibility**: Access project colors directly using `context.colors` (extends context with active theme colors, e.g. `context.colors.background`).
- **Responsive Layouts**: Use `.w` (width), `.h` (height), `.sp` (font size), `.r` (radius) on standard Flutter containers.
- **Core Widgets**: Prefer standard `Ck` prefixed UI components (`CkText`, `CkButton`, `CkTextField`) to ensure cohesive design tokens, fonts, and styles.
