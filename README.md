# Next Gen

A modern Flutter application built with GetX for state management, featuring a clean onboarding flow with animated backgrounds and professional UI components.
## Features

- Animated Onboarding Experience with custom liquid blobs and vertical lines
- Sign-In Flow with mobile number authentication and OTP verification
- Profile Setup form with field validation and custom dropdowns
- Smooth dot expansion transitions between screens
- Responsive Design with Inter font family

## Project Structure

```
lib/
├── app/
│   ├── modules/
│   │   ├── common/              # Shared utilities and components
│   │   │   ├── bindings/
│   │   │   ├── constants/
│   │   │   ├── controllers/
│   │   │   ├── helpers/
│   │   │   ├── services/
│   │   │   ├── styles/
│   │   │   └── views/
│   │   ├── home/                # Home screen module
│   │   │   ├── bindings/
│   │   │   ├── controllers/
│   │   │   └── views/
│   │   ├── signin/              # Sign-in module
│   │   │   ├── bindings/
│   │   │   ├── controllers/
│   │   │   └── views/
│   │   └── tell_us_about_you/   # Profile setup module
│   │       ├── bindings/
│   │       ├── controllers/
│   │       └── views/
│   └── routes/
│       ├── app_pages.dart
│       └── app_routes.dart
└── main.dart
```

## Tech Stack

- **Framework**: Flutter SDK (>=3.1.2 <4.0.0)
- **State Management**: GetX (^4.6.6)
- **Dependencies**:
  - `lottie` (^2.7.0) - Animations
  - `google_fonts` (^4.0.3) - Typography
  - `pin_code_fields` (^7.4.0) - OTP input
  - `fluttertoast` (^8.2.5) - Toast messages
  - `stop_watch_timer` (^2.0.0) - Timer functionality
  - `form_field_validator` (^1.1.0) - Form validation

## Getting Started

### Prerequisites

- Flutter SDK (>=3.1.2)
- Java 17 or 21
- Android Studio / VS Code with Flutter extensions
- Xcode (for iOS development on macOS)

### Installation

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Build Commands

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# Web
flutter build web --release

# iOS
flutter build ios --release
```

## Design System

#### Colors

The app uses a white-based color scheme with `white` as the primary seed color. See [`colors.dart`](lib/app/modules/common/constants/colors.dart) for constants.

#### Typography

- Font Family: Inter (via Google Fonts)
- Home Screen: Bold 56px typography for headlines

#### Reusable Components

Located in [`lib/app/modules/common/views/`](lib/app/modules/common/views/):

| Component | File | Description |
|------|------|------|
| `PrimaryButton` | [`primary_button.dart`](lib/app/modules/common/views/primary_button.dart) | Standardized button component |
| `CommonTextFormFieldView` | [`common_text_form_field_view.dart`](lib/app/modules/common/views/common_text_form_field_view.dart) | Reusable text input field |
| `CommonDropdownView` | [`common_dropdown_view.dart`](lib/app/modules/common/views/common_dropdown_view.dart) | Custom dropdown widget |
| `AnimatedBackgroundView` | [`animated_background_view.dart`](lib/app/modules/common/views/animated_background_view.dart) | Animated background with blobs |
| `CommonView` | [`common_view.dart`](lib/app/modules/common/views/common_view.dart) | Base view component |

## Modules

### Common Module

Shared utilities, constants, controllers, and components used across the app.

**Key Files:**
- [`CommonBinding`](lib/app/modules/common/bindings/common_binding.dart) - Dependency injection
- [`CommonController`](lib/app/modules/common/controllers/common_controller.dart) - Shared state
- [`Colors`](lib/app/modules/common/constants/colors.dart) - Color constants
- [`UIConstants`](lib/app/modules/common/constants/ui_constants.dart) - UI configuration
- [`NavigationService`](lib/app/modules/common/services/navigation_service.dart) - Navigation helper
- [`CommonFunctions`](lib/app/modules/common/helpers/common_functions.dart) - Utility functions
- [`Styles`](lib/app/modules/common/styles/styles.dart) - Style definitions

### Home Module

Landing screen with animated transition to sign-in.

**Key Files:**
- [`HomeBinding`](lib/app/modules/home/bindings/home_binding.dart)
- [`HomeController`](lib/app/modules/home/controllers/home_controller.dart)
- [`HomeView`](lib/app/modules/home/views/home_view.dart)
- [`LandingTransitionView`](lib/app/modules/home/views/landing_transition_view.dart) - Dot expansion animation

### Signin Module

Mobile number authentication and OTP verification flow.

**Key Files:**
- [`SigninBinding`](lib/app/modules/signin/bindings/signin_binding.dart)
- [`SigninController`](lib/app/modules/signin/controllers/signin_controller.dart)
- [`SigninView`](lib/app/modules/signin/views/signin_view.dart)
- [`VerifyMobileNumberOtpView`](lib/app/modules/signin/views/verify_mobile_number_otp_view.dart)

### Tell Us About You Module

Profile setup form with validation.

**Key Files:**
- [`TellUsAboutYouBinding`](lib/app/modules/tell_us_about_you/bindings/tell_us_about_you_binding.dart)
- [`TellUsAboutYouController`](lib/app/modules/tell_us_about_you/controllers/tell_us_about_you_controller.dart)
- [`TellUsAboutYouView`](lib/app/modules/tell_us_about_you/views/tell_us_about_you_view.dart)

## Routes

Routes are defined in:
- [`app_pages.dart`](lib/app/routes/app_pages.dart) - Route pages configuration
- [`app_routes.dart`](lib/app/routes/app_routes.dart) - Route names

## Testing

```bash
flutter test
```

## Configuration

#### Android

- Min SDK: 21
- Target SDK: 34
- Gradle: 8.5
- AGP: 8.1.0
- Java: 17/21

#### iOS

Ensure minimum deployment target is set appropriately in [`ios/Runner.xcodeproj`](ios/Runner.xcodeproj).

## Assets

- [`assets/lottie/background.json`](assets/lottie/background.json) - Background animation

---

*Built with Flutter and GetX*
