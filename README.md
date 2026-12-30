# Lab1ssw3401 — First Flutter App

A simple introductory Flutter application demonstrating custom reusable `StatelessWidget` components, gradient background layout, and button callbacks.

## Features

- Vertical linear gradient background (`Colors.blue` to `Colors.purple`)
- Centered `Column` layout displaying a custom heading and interactive button
- Reusable `CustomText` widget with configurable size, color, weight, style, and alignment
- Reusable `CustomButton` widget wrapping `TextButton` with callback handling (`_handleButtonPressed`)
- Widget test verifying component rendering and button interaction

## Project Structure

- `lib/main.dart` — Application entry point (`main`), `MyApp` root widget, gradient layout, and button callback
- `lib/custom_text.dart` — Reusable `CustomText` widget supporting `fontSize`, `color`, `fontWeight`, `fontStyle`, and `textAlign`
- `lib/custom_button.dart` — Reusable `CustomButton` widget using `CustomText` and a required `onPressed` callback
- `test/widget_test.dart` — Widget test for `CustomText`, `CustomButton`, and tap behavior

## Getting Started

Run the following commands from the project root:

```bash
# Install dependencies
flutter pub get

# Run the application
flutter run

# Run static analysis
flutter analyze

# Run widget tests
flutter test
```
