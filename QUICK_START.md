# Quick Start Guide 🚀

## For Busy Reviewers - 5 Minute Setup

### Step 1: Prerequisites (1 minute)
```bash
flutter doctor
```
Make sure Flutter is installed and working.

### Step 2: Get Dependencies (1 minute)
```bash
cd g:\car_rental_booking
flutter pub get
```

### Step 3: Run the App (3 minutes)
```bash
flutter run
```

That's it! The app should launch on your emulator/device.

---

## Test Credentials

**Login with ANY email and password:**
- Email: `test@example.com`
- Password: `password`

---

## Quick Feature Tour (2 minutes)

1. **Login** → Use any email/password
2. **Browse** → See 10 different cars
3. **Search** → Type "Toyota" or "Honda"
4. **Filter** → Tap "SUV" or "Sedan"
5. **Details** → Tap any car
6. **Book** → Tap "Book Now"
7. **Dates** → Select start and end dates
8. **Confirm** → See booking confirmation

---

## Project Structure (Quick Reference)

```
lib/
├── screens/     → 5 UI screens
├── providers/   → 3 state managers
├── models/      → 3 data models
├── widgets/     → Reusable components
├── utils/       → Helpers & constants
└── data/        → Mock data (10 cars)
```

---

## Key Files to Review

1. **README.md** - Full documentation
2. **lib/main.dart** - App entry point
3. **lib/providers/car_provider.dart** - State management example
4. **lib/screens/car_list_screen.dart** - Main screen
5. **lib/models/car_model.dart** - Data model example

---

## Technologies Used

- **Flutter** 3.38.5
- **Provider** (State Management)
- **Google Fonts** (Typography)
- **Material Design 3** (UI)

---

## What to Look For

✅ Clean folder structure  
✅ Provider state management  
✅ Form validation  
✅ Smooth animations  
✅ Professional UI  
✅ Well-documented code  

---

## Common Issues & Quick Fixes

**No devices found?**
```bash
flutter devices
# Start an emulator or connect a device
```

**Build errors?**
```bash
flutter clean
flutter pub get
flutter run
```

**Deprecation warnings?**
- These are just warnings, app works fine
- See TECHNICAL_NOTES.md for details

---

## Need More Info?

- **Full Documentation**: README.md
- **Running Instructions**: HOW_TO_RUN.md
- **Technical Details**: TECHNICAL_NOTES.md
- **Project Summary**: PROJECT_SUMMARY.md

---

**Happy Testing! 🎉**
