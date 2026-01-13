# How to Run the Car Rental Booking App

## Prerequisites

Before running the app, make sure you have:

1. **Flutter SDK** installed (version 3.10.4 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   
2. **Android Studio** or **VS Code** with Flutter extensions

3. **Android Emulator** or **Physical Android Device**
   - For iOS: Xcode and iOS Simulator (Mac only)

4. **Git** (to clone the repository)

## Step-by-Step Instructions

### 1. Verify Flutter Installation

Open a terminal/command prompt and run:

```bash
flutter doctor
```

Make sure you see checkmarks (✓) for:
- Flutter SDK
- Android toolchain
- Android Studio / VS Code
- Connected device or emulator

### 2. Navigate to Project Directory

```bash
cd g:\car_rental_booking
```

Or wherever you have the project located.

### 3. Install Dependencies

```bash
flutter pub get
```

This will download all required packages:
- provider (state management)
- intl (date formatting)
- google_fonts (typography)

### 4. Start an Emulator

**Option A: Android Studio**
- Open Android Studio
- Click on "AVD Manager"
- Start an emulator

**Option B: Command Line**
```bash
flutter emulators
flutter emulators --launch <emulator_id>
```

**Option C: Physical Device**
- Enable Developer Options on your Android device
- Enable USB Debugging
- Connect via USB
- Run `flutter devices` to verify connection

### 5. Run the App

```bash
flutter run
```

The app will build and launch on your connected device/emulator.

**For specific device:**
```bash
flutter run -d <device_id>
```

### 6. Hot Reload During Development

While the app is running:
- Press `r` to hot reload
- Press `R` to hot restart
- Press `q` to quit

## Testing the App

### Login/Signup

The app uses **mock authentication**, so you can use any credentials:

**Example Login:**
- Email: `test@example.com`
- Password: `password123`

**Example Signup:**
- Name: `Your Name`
- Email: `your.email@example.com`
- Phone: `9876543210`
- Password: `password123`

### Browse Cars

1. After login, you'll see the car list
2. Use the search bar to find specific cars
3. Tap category chips to filter by type
4. Pull down to refresh the list

### View Car Details

1. Tap any car card
2. Scroll to see specifications and features
3. Check availability status
4. Note the price per day

### Make a Booking

1. On car detail screen, tap "Book Now"
2. Form will be pre-filled with your details
3. Select start and end dates
4. Enter pickup and drop-off locations
5. Review the price calculation
6. Tap "Confirm Booking"
7. View your booking confirmation

## Troubleshooting

### Issue: "Flutter command not found"

**Solution**: Add Flutter to your PATH
```bash
# Windows
set PATH=%PATH%;C:\path\to\flutter\bin

# Mac/Linux
export PATH="$PATH:/path/to/flutter/bin"
```

### Issue: "No devices found"

**Solution**: 
- Make sure emulator is running
- For physical device, check USB debugging is enabled
- Run `flutter devices` to see available devices

### Issue: "Gradle build failed"

**Solution**:
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

### Issue: "Package not found"

**Solution**:
```bash
flutter clean
flutter pub get
```

### Issue: Images not loading

**Solution**: 
- Make sure you have internet connection
- Images are loaded from Unsplash (online)
- Check firewall/proxy settings

### Issue: Deprecation warnings

**Solution**: 
- These are just warnings, not errors
- The app will run perfectly fine
- See TECHNICAL_NOTES.md for details

## Building for Release

### Android APK

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (for Play Store)

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### iOS (Mac only)

```bash
flutter build ios --release
```

## Project Structure Quick Reference

```
lib/
├── main.dart                    # App entry point
├── screens/                     # All UI screens
│   ├── welcome_screen.dart      # Login/Signup
│   ├── car_list_screen.dart     # Browse cars
│   ├── car_detail_screen.dart   # Car details
│   ├── booking_form_screen.dart # Booking form
│   └── booking_confirmation_screen.dart # Confirmation
├── providers/                   # State management
│   ├── auth_provider.dart
│   ├── car_provider.dart
│   └── booking_provider.dart
├── models/                      # Data models
├── widgets/                     # Reusable widgets
├── utils/                       # Helper functions
└── data/                        # Mock data
```

## Common Commands Reference

```bash
# Check Flutter version
flutter --version

# List all devices
flutter devices

# Run in debug mode
flutter run

# Run in release mode
flutter run --release

# Run on specific device
flutter run -d <device_id>

# Clean build files
flutter clean

# Get dependencies
flutter pub get

# Update dependencies
flutter pub upgrade

# Analyze code
flutter analyze

# Format code
flutter format .

# Build APK
flutter build apk

# Build App Bundle
flutter build appbundle
```

## Performance Tips

1. **Use Release Mode** for better performance:
   ```bash
   flutter run --release
   ```

2. **Enable Performance Overlay** (debug mode):
   - Press `P` while app is running

3. **Check Performance**:
   ```bash
   flutter run --profile
   ```

## Getting Help

If you encounter any issues:

1. Check the error message carefully
2. Run `flutter doctor` to verify setup
3. Check TECHNICAL_NOTES.md for known issues
4. Google the error message
5. Check Flutter documentation: https://flutter.dev/docs
6. Stack Overflow: https://stackoverflow.com/questions/tagged/flutter

## Next Steps

After running the app:

1. ✅ Test all features
2. ✅ Try different screen sizes
3. ✅ Test on both Android and iOS (if available)
4. ✅ Review the code structure
5. ✅ Read the README.md for detailed documentation
6. ✅ Check TECHNICAL_NOTES.md for implementation details

## Demo Flow

For the best demo experience:

1. **Start**: Open app → See welcome screen
2. **Login**: Enter any email/password → Tap Login
3. **Browse**: See car list → Try search → Try filters
4. **Details**: Tap a car → View specifications
5. **Book**: Tap "Book Now" → Fill form → Select dates
6. **Confirm**: Review price → Confirm booking
7. **Success**: See confirmation → Back to home

## Video Recording (Optional)

To record a demo:

1. **Android**: Use built-in screen recorder
2. **iOS**: Use QuickTime (Mac)
3. **Cross-platform**: Use OBS Studio
4. **Loom**: Record with webcam commentary

---

**Need Help?** Contact: [Your Email]

**Enjoy exploring the app! 🚗**
