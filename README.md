# BMI Calculator

A responsive Flutter application for calculating Body Mass Index (BMI), with a consistent interface on Android and Web.

## Features

- Gender selection
- Height adjustment using a slider
- Weight and age counters
- BMI calculation and category display
- Recalculate and return to the home screen
- Responsive layout using Flutter widgets, without additional responsive-design packages

## Screenshots

### Android

| Home Screen | Result Screen |
| :---: | :---: |
| <img src="screenshots/android-home.webp" width="260" alt="Android home screen"> | <img src="screenshots/android-result.webp" width="260" alt="Android result screen"> |

### Web (Chrome)

**Home Screen**

![Web home screen](screenshots/web-home.webp)

**Result Screen**

![Web result screen](screenshots/web-result.webp)

## Responsive Design

The application uses `LayoutBuilder`, `ConstrainedBox`, `SingleChildScrollView`, `SafeArea`, `Expanded`, and `Wrap` to adapt to available space and reduce layout overflow. The desktop content is centered with a maximum width of 600 logical pixels.

## Project Structure

```text
lib/
├── main.dart
├── bim_calculator.dart
├── home_screen.dart
├── result_screen.dart
└── widget/
    ├── counter_calulation.dart
    └── gender_card.dart
```

## Getting Started

Install the Flutter SDK and configure an Android emulator or Chrome. From the project root, run:

```bash
flutter pub get
```

### Android

Connect an Android device or start an emulator, then run:

```bash
flutter devices
flutter run -d <android-device-id>
```

### Web

```bash
flutter run -d chrome
```

## BMI Formula

BMI = weight (kg) / height (m)²

| BMI | Category |
| --- | --- |
| Below 18.5 | Underweight |
| 18.5 to below 25 | Normal |
| 25 to below 30 | Overweight |
| 30 and above | Obese |

## Technologies

- Flutter
- Dart
- Material Design

## Known Limitations

The supplied Android and Web screenshots demonstrate the current interface. The result description is currently static and may not match the calculated category. On short browser windows, scrolling may be necessary to reach the lower controls. iOS execution has not been verified.
