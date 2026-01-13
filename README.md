# Car Rental Booking App

A beautiful and functional car rental booking application built with Flutter as part of a technical assessment for Trizion.

## 📱 About The App

This is a multi-screen mobile application that allows users to browse available cars, view detailed specifications, and make rental bookings. The app demonstrates clean code architecture, proper state management, and modern UI/UX design principles.

## ✨ Features

### 1. **Welcome/Login Screen**
- Beautiful gradient design with smooth animations
- Toggle between Login and Sign Up modes
- Form validation for email, password, name, and phone
- Mock authentication (no backend required)
- Animated transitions for better UX

### 2. **Car List Page**
- Displays all available cars with images and details
- Search functionality to find cars by name or brand
- Category filtering (All, SUV, Sedan, Hatchback, MUV)
- Pull-to-refresh to reload car data
- Personalized greeting based on time of day
- User profile menu with logout option

### 3. **Car Detail Page**
- Expandable app bar with hero animation
- Comprehensive car specifications (seats, transmission, fuel type, category)
- Star rating display
- List of car features with icons
- Availability status indicator
- Price per day prominently displayed
- "Book Now" button (disabled if car is not available)

### 4. **Booking Form**
- Pre-filled user information from login
- Date pickers for start and end dates
- Pickup and drop-off location fields
- Real-time price calculation based on selected dates
- Form validation for all required fields
- Visual price summary showing:
  - Total days
  - Price per day
  - Total amount

### 5. **Booking Confirmation Page**
- Success animation with checkmark
- Unique booking ID generation
- Complete booking summary including:
  - Car details with image
  - Customer information
  - Booking dates and duration
  - Pickup and drop-off locations
  - Price breakdown
- Confirmation message
- "Back to Home" button

## 🏗️ Architecture & Code Structure

### Folder Structure
```
lib/
├── data/
│   └── mock_data.dart          # Mock car data
├── models/
│   ├── car_model.dart          # Car data model
│   ├── user_model.dart         # User data model
│   └── booking_model.dart      # Booking data model
├── providers/
│   ├── auth_provider.dart      # Authentication state management
│   ├── car_provider.dart       # Car listing state management
│   └── booking_provider.dart   # Booking state management
├── screens/
│   ├── welcome_screen.dart              # Login/Signup screen
│   ├── car_list_screen.dart             # Car listing screen
│   ├── car_detail_screen.dart           # Car details screen
│   ├── booking_form_screen.dart         # Booking form screen
│   └── booking_confirmation_screen.dart # Confirmation screen
├── utils/
│   ├── constants.dart          # App constants (colors, sizes, etc.)
│   └── helpers.dart            # Helper functions
├── widgets/
│   └── car_card.dart           # Reusable car card widget
└── main.dart                   # App entry point
```

### Why This Structure?

1. **Separation of Concerns**: Each folder has a specific responsibility
   - `models/`: Data structures and serialization
   - `providers/`: State management logic
   - `screens/`: UI screens
   - `widgets/`: Reusable UI components
   - `utils/`: Helper functions and constants
   - `data/`: Mock data (would be API calls in production)

2. **Scalability**: Easy to add new features without affecting existing code

3. **Maintainability**: Clear organization makes code easy to find and update

4. **Testability**: Separated business logic from UI makes testing easier

## 🔧 State Management - Provider

### Why Provider?

I chose **Provider** for state management because:

1. **Official Recommendation**: Recommended by the Flutter team
2. **Simple & Intuitive**: Easy to understand and implement
3. **Performance**: Efficient rebuilds only when necessary
4. **Widely Used**: Large community support and documentation
5. **Perfect for MVP**: Ideal for this project's scope

### How It Works

#### 1. **AuthProvider** (`lib/providers/auth_provider.dart`)
- **Purpose**: Manages user authentication state
- **What it does**:
  - Handles login and signup
  - Stores current user information
  - Tracks authentication status
  - Provides logout functionality
- **Why**: Centralizes authentication logic and makes user data accessible throughout the app

#### 2. **CarProvider** (`lib/providers/car_provider.dart`)
- **Purpose**: Manages car listing and filtering
- **What it does**:
  - Loads car data from mock source
  - Handles search functionality
  - Manages category filtering
  - Provides filtered car lists
- **Why**: Separates data fetching and filtering logic from UI, making it reusable

#### 3. **BookingProvider** (`lib/providers/booking_provider.dart`)
- **Purpose**: Manages booking operations
- **What it does**:
  - Creates new bookings
  - Stores booking history
  - Retrieves user bookings
  - Updates booking status
- **Why**: Centralizes booking logic and maintains booking state across screens

### Provider Implementation Example

```dart
// In main.dart - Setting up providers
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => CarProvider()),
    ChangeNotifierProvider(create: (_) => BookingProvider()),
  ],
  child: MaterialApp(...),
)

// In screens - Using providers
final authProvider = Provider.of<AuthProvider>(context);
final carProvider = Provider.of<CarProvider>(context);
```

## 📦 Dependencies

### Core Dependencies

1. **flutter** - Framework
   - Why: Cross-platform mobile development

2. **provider: ^6.1.1** - State Management
   - Why: Simple, efficient state management solution
   - What it does: Manages app state and notifies UI of changes

3. **intl: ^0.19.0** - Internationalization
   - Why: Date formatting and currency formatting
   - What it does: Formats dates (e.g., "15 Jan 2026") and currency (e.g., "₹5,500")

4. **google_fonts: ^6.1.0** - Typography
   - Why: Beautiful, professional fonts
   - What it does: Provides Poppins font family for consistent, modern typography

## 🎨 Design Decisions

### UI/UX Principles

1. **Material Design 3**: Modern, clean interface
2. **Gradient Backgrounds**: Visual appeal and depth
3. **Card-based Layout**: Clear content separation
4. **Hero Animations**: Smooth transitions between screens
5. **Consistent Color Scheme**: Professional blue gradient theme
6. **Responsive Design**: Works on different screen sizes

### Color Palette

- **Primary**: Blue (#2196F3) - Trust and professionalism
- **Secondary**: Cyan (#00BCD4) - Modern and fresh
- **Success**: Green (#4CAF50) - Positive actions
- **Error**: Red (#F44336) - Warnings and errors
- **Background**: Light Gray (#F5F5F5) - Easy on eyes

## 🚀 How to Run

### Prerequisites

- Flutter SDK (3.10.4 or higher)
- Dart SDK (3.10.4 or higher)
- Android Studio / VS Code
- Android Emulator or Physical Device

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd car_rental_booking
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Testing the App

1. **Login**: Use any email and password (mock authentication)
   - Example: email@example.com / password123

2. **Browse Cars**: Scroll through the car list, use search and filters

3. **View Details**: Tap any car to see full details

4. **Make Booking**: 
   - Click "Book Now"
   - Fill in the form
   - Select dates
   - Confirm booking

## 📝 Key Features Explained

### 1. Mock Data
- Located in `lib/data/mock_data.dart`
- Contains 10 different cars with realistic data
- Includes various categories: SUV, Sedan, Hatchback, MUV
- No backend required - perfect for MVP demonstration

### 2. Form Validation
- Email format validation
- Password length check (minimum 6 characters)
- Required field validation
- Date validation (end date must be after start date)

### 3. Price Calculation
- Automatic calculation based on selected dates
- Real-time updates when dates change
- Clear breakdown showing:
  - Days × Price per day = Total

### 4. Search & Filter
- Search by car name or brand
- Filter by category
- Combined search and filter functionality
- Real-time results

## 🔄 Data Flow

```
User Action → Provider Method → State Update → UI Rebuild
```

Example: Searching for a car
1. User types in search box
2. `CarProvider.searchCars()` is called
3. Provider filters car list
4. `notifyListeners()` triggers UI update
5. Screen rebuilds with filtered results

## 🔮 Future Enhancements

If this were a production app, I would add:

1. **Backend Integration**: Firebase or REST API
2. **Payment Gateway**: Razorpay/Stripe integration
3. **User Profile**: Edit profile, view booking history
4. **Push Notifications**: Booking reminders
5. **Maps Integration**: Show pickup/dropoff locations
6. **Reviews & Ratings**: User feedback system
7. **Admin Panel**: Manage cars and bookings
8. **Image Upload**: Allow users to upload documents
9. **Multi-language**: Support for multiple languages
10. **Dark Mode**: Theme switching

## 👨‍💻 Developer Notes

### Code Quality

- **Clean Code**: Meaningful variable names, proper comments
- **DRY Principle**: Reusable widgets and functions
- **Error Handling**: Proper error states and user feedback
- **Performance**: Efficient rebuilds, lazy loading
- **Accessibility**: Semantic widgets, proper labels


## 📧 Contact

**Abhilash**
- Email: abhilash01223@gmail.com


## 🙏 Acknowledgments

- Flutter Team for the amazing framework
- Trizion for the opportunity
- Material Design for UI guidelines

---

**Note**: This is a demo application created for a technical assessment. It uses mock data and does not connect to any real backend services.


