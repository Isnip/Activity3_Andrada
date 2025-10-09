# act_04

A cross-platform Flutter project.

## Project Structure

```
act_04/
  ├── android/        # Android platform code
  ├── ios/            # iOS platform code
  ├── linux/          # Linux platform code
  ├── macos/          # macOS platform code
  ├── windows/        # Windows platform code
  ├── web/            # Web platform code
  ├── lib/            # Dart source code
  ├── test/           # Unit and widget tests
  ├── pubspec.yaml    # Flutter dependencies and config
  ├── README.md       # Project documentation
  └── ...             # Other config and tool files
```

## Getting Started

This project is a starting point for a Flutter application.  
To run or build the app, ensure you have [Flutter installed](https://docs.flutter.dev/get-started/install).

### Setup

1. **Clone the repository:**
   ```sh
   git clone <your-repo-url>
   cd act_04
   ```

2. **Install dependencies:**
   ```sh
   flutter pub get
   ```

### Running the App

- **Android/iOS:**
  ```sh
  flutter run
  ```
- **Web:**
  ```sh
  flutter run -d chrome
  ```
- **Windows:**
  ```sh
  flutter run -d windows
  ```
- **macOS:**
  ```sh
  flutter run -d macos
  ```
- **Linux:**
  ```sh
  flutter run -d linux
  ```

### Building for Release

- **Android:**
  ```sh
  flutter build apk
  ```
- **iOS:**
  ```sh
  flutter build ios
  ```
- **Web:**
  ```sh
  flutter build web
  ```
- **Windows:**
  ```sh
  flutter build windows
  ```
- **macOS:**
  ```sh
  flutter build macos
  ```
- **Linux:**
  ```sh
  flutter build linux
  ```

## Configuration

- **Dependencies:** Managed in [`pubspec.yaml`](pubspec.yaml)
- **Analysis Options:** See [`analysis_options.yaml`](analysis_options.yaml)
- **Platform-specific code:**  
  - Android: [`android/`](android/)
  - iOS: [`ios/`](ios/)
  - Linux: [`linux/`](linux/)
  - macOS: [`macos/`](macos/)
  - Windows: [`windows/`](windows/)
  - Web: [`web/`](web/)

## Testing

Run all tests with:
```sh
flutter test
```

## Resources

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)
- [Flutter Documentation](https://docs.flutter.dev/)
