# FoodieGo – Module 05: Advanced Mobile Development

A Flutter food-ordering prototype demonstrating advanced state management, device hardware APIs, permissions, notifications, error handling, and build configuration.

## Features
- Restaurant menu with category filtering.
- Cart state managed with Provider.
- Quantity updates, item removal, and total calculation.
- Checkout form with validation and a local order confirmation.
- Device location request using Geolocator.
- Camera/gallery image selection using Image Picker (for a profile/food photo preview).
- Local notifications for order confirmation.
- Loading, empty, permission-denied, and error states.

## Tech stack
Flutter, Dart, Provider, Geolocator, Image Picker, Flutter Local Notifications.

## Requirements
- Flutter stable SDK
- Android Studio / VS Code
- Android emulator or Android device
- For iOS, configure the corresponding permission descriptions in `ios/Runner/Info.plist`.

## Setup
1. Extract this repository.
2. Check the Flutter installation:
   ```bash
   flutter doctor
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Generate platform scaffolding if needed:
   ```bash
   flutter create .
   ```
   Keep the supplied `lib/` and `pubspec.yaml` files.
5. Run:
   ```bash
   flutter run
   ```

## Android permissions
Add the following permissions inside the top-level `<manifest>` element in `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
```
Image Picker uses the platform photo picker where supported. Review current Android/iOS plugin setup instructions before release.

## Project structure
```text
FoodieGo_Module05/
├── lib/
│   ├── main.dart
│   ├── models/food_item.dart
│   ├── providers/cart_provider.dart
│   ├── services/device_service.dart
│   ├── services/notification_service.dart
│   └── screens/
│       ├── home_page.dart
│       ├── cart_page.dart
│       └── checkout_page.dart
├── docs/LEARNING_NOTES.md
├── pubspec.yaml
└── README.md
```

## Performance profiling
Use Flutter DevTools:
1. Run the app in profile mode: `flutter run --profile`.
2. Open DevTools and inspect the Performance view.
3. Check frame rendering, rebuild activity, and memory usage.
4. Use the Flutter Inspector to identify unnecessary widget rebuilds.
5. Record screenshots and observations in your submission.

## Build configurations
- Debug: `flutter run`
- Profile: `flutter run --profile`
- Release APK: `flutter build apk --release`
- App bundle: `flutter build appbundle --release`

## Submission evidence checklist
- Home/menu screen
- Category filtering
- Cart with quantity updates
- Checkout confirmation
- Location permission and location result (test only with consent)
- Camera/gallery image preview
- Notification permission and sample notification
- Flutter DevTools performance view
- Successful release build output

## Notes
This is a learning prototype. Checkout does not process real payments or place real restaurant orders. Location and camera/gallery access are requested only after the user taps the relevant control. Test permission-denied and service-disabled cases. Do not commit signing keys or private credentials.
