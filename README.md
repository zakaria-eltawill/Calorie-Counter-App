# Calorie Counter App

A Flutter mobile application for tracking daily calorie intake with Firebase backend integration. This project was developed as a final exam for Mobile Application Development course.

## Features

### Core Functionality
- ✅ **Create food entries** - Add food items with calories, quantity, and meal type
- ✅ **Read totals** - View daily calorie totals and entry summaries
- ✅ **Update quantities** - Edit existing food entries
- ✅ **Delete entries** - Remove food entries from your log

### Advanced Features
- 🔍 **Search & Filter** - Enhanced search bar with focus animations and color-coded meal type filters
- 🍎 **USDA Food Database Integration** - Real-time autocomplete search using USDA FoodData Central API
- 📤 **Export/Import** - Export entries to JSON and import from backup files
- 🔐 **Authentication** - Email/password authentication via Firebase Auth with enhanced UI
- ☁️ **Cloud Sync** - Real-time data synchronization with Firestore
- 🌓 **Theme Support** - Light mode (default) and dark mode with smooth transitions
- 🌍 **Full Arabic Localization** - Complete UI translation to Arabic with Cairo typography (default language)
- 🔄 **Language Toggle** - Switch between Arabic and English from sign-in, sign-up, and home screens
- 📱 **Modern UI** - Material Design 3 with enhanced app bar menu, search bar, and polished cards
- 🖼️ **Smart Image Integration** - Automatic food image matching from local assets
- 🎨 **Enhanced Cards** - Larger, more readable food entry cards with complete meal type display

## Project Structure

```
lib/
├── assets/              # Image assets and URLs
├── models/              # Data models (FoodEntry, UserPreferences)
├── repositories/        # Firebase repositories (Auth, FoodEntry)
├── screens/            # UI screens (Auth, Home)
│   ├── auth/           # Sign in/up screens
│   └── home/           # Main calorie tracking screen
├── services/           # Business logic services (Export/Import)
├── state/              # State management (Providers)
├── theme/              # App theming (Material 3)
└── widgets/            # Reusable UI components
```

## Setup Instructions

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Firebase account
- Android Studio / VS Code with Flutter extensions

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd zakaria_final_exam
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com)
   - Enable Firebase Authentication (Email/Password provider)
   - Enable Cloud Firestore Database (start in production mode)
   - Register your Android app in Firebase Console
   - Download `google-services.json` and place it in `android/app/`
   - Run `flutterfire configure` to generate `firebase_options.dart`
   - Configure Firestore security rules to allow authenticated users to read/write their own data

4. **Run the app**
   ```bash
   flutter run
   ```

### Firebase Configuration

The app requires:
- **Firebase Authentication** with Email/Password enabled
- **Cloud Firestore** database (production mode)
- **Android app** registered in Firebase Console
- `google-services.json` placed in `android/app/`

For Firestore security rules, ensure authenticated users can only access their own food entries:
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/foodEntries/{entryId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## Usage

1. **Sign Up/Sign In**
   - Create an account or sign in with email/password
   - Your data is synced to Firebase and accessible across devices

2. **Add Food Entries**
   - Tap the "+ Add food" button
   - **Smart Search**: Start typing in the "Name" field to search the USDA Food Database
   - Select a food from the dropdown results to auto-fill name, description, and calories
   - Enter quantity (defaults to "1") and meal type
   - Entries are saved to Firestore in real-time

3. **Search & Filter**
   - Use the enhanced search bar to find entries by name or description
   - Search bar features focus animations and clear button
   - Use color-coded filter chips to filter by meal type:
     - 🟠 Breakfast (Orange)
     - 🔵 Lunch (Blue)
     - 🟣 Dinner (Purple)
     - 🟢 Snack (Green)

4. **Edit Entries**
   - Tap the edit icon on any entry card
   - Modify details and save changes

5. **Export/Import**
   - Export: Open the menu (three dots) in the app bar and select "Export entries" to save as JSON
   - Import: Open the menu and select "Import entries" to load from a JSON file

6. **Theme Toggle**
   - Open the menu (three dots) in the app bar
   - Select "Light mode" or "Dark mode" to switch themes
   - Theme preference is saved and persists across app restarts

7. **Language Selection**
   - The app defaults to **Arabic** with Cairo typography
   - Toggle language using the language icon on sign-in, sign-up, or home screens
   - Switch between Arabic (العربية) and English
   - Language preference is saved and persists across app restarts
   - All UI elements are fully localized including:
     - App bar, menus, buttons, and labels
     - Form fields and validation messages
     - Meal types, units, and measurements
     - Success/error messages and dialogs

8. **View Totals**
   - Daily calorie total is displayed at the top of the home screen
   - Updates automatically as you add/remove entries
   - Shows total calories and number of entries

## Technical Details

### State Management
- **Provider** pattern for state management
- `AuthProvider` - Manages authentication state
- `FoodEntriesProvider` - Manages food entries with Firestore real-time updates
- `PreferencesProvider` - Manages user preferences (theme mode and locale)

### Backend
- **Firebase Authentication** - Email/password authentication
- **Cloud Firestore** - NoSQL database for food entries
- Data structure: `users/{userId}/foodEntries/{entryId}`

### Performance Optimizations
- **Lazy loading** - ListView.builder for efficient list rendering
- **Real-time updates** - Firestore streams for live data synchronization
- **Local assets** - Images stored in assets folder (not Firebase Storage)
- **Debounced search** - USDA API searches are debounced (500ms) to reduce API calls

### Design System
- **Material Design 3** - Modern Material Design principles with enhanced UI components
- **Custom theme** - Light mode (default) and dark mode with custom color palette and smooth transitions
- **Google Fonts** - Dynamic font selection: **Cairo** for Arabic, **Inter** for English
- **Internationalization** - Full Arabic localization with RTL support (default language)
- **Reusable widgets** - Component library with 5+ custom widgets
- **Enhanced UI** - Modern app bar with menu, animated search bar, and color-coded filters
- **Food Entry Cards** - Large, readable cards with complete meal type display and food images
- **Visual polish** - Shadows, elevations, focus states, and professional styling throughout
- **Launcher Icon** - Custom apple icon with heartbeat line, configured with rounded square border

## Project Requirements Compliance

This project fulfills all requirements from the course project plan:

### Week 1: UI Foundation & Data Modeling ✅
- Material Design 3 theme with light/dark modes
- Custom color palette and typography
- Component library (5+ reusable widgets)
- Comprehensive FoodEntry data model with JSON serialization

### Week 2: State Management & Backend Integration ✅
- Provider state management implementation
- Firebase Authentication (email/password)
- Firestore database integration
- CRUD operations with real-time updates
- Network error handling

### Week 3: Advanced Features & Documentation ✅
- Search and filtering functionality
- Export/import functionality
- Performance optimizations (lazy loading)
- Complete Arabic localization with English support
- Language toggle and locale persistence
- Comprehensive documentation (README, Firebase guide, AI log)

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  google_fonts: ^6.2.1
  provider: ^6.1.2
  firebase_core: ^3.8.0
  firebase_auth: ^5.3.4
  cloud_firestore: ^5.5.1
  file_picker: ^8.1.4
  share_plus: ^10.1.2
  path_provider: ^2.1.5
  http: ^1.2.2
  flutter_localizations:
    sdk: flutter
  intl: ^0.20.2
```

## App Icon

The app features a custom launcher icon:
- **Design**: Red apple with white heartbeat/ECG line
- **Style**: Rounded square border matching other Android apps
- **Location**: `lib/assets/launcher_icon.jpg`
- **Configuration**: Adaptive icon with white background for rounded square appearance

## USDA Food Database Integration

The app integrates with the **USDA FoodData Central API** to provide:
- **Real-time food search** - Search over 300,000+ foods from the USDA database
- **Automatic calorie lookup** - Calories are automatically populated when selecting a food
- **Autocomplete search** - Type in the name field to see instant search results
- **Smart data population** - Name, description (brand), and calories auto-fill on selection

### How It Works
1. User types in the "Name" field (minimum 2 characters)
2. App searches USDA database after 500ms of no typing (debounced)
3. Dropdown shows up to 5 matching foods with calories
4. Selecting a food auto-fills: name, description (brand), and calories
5. User can still manually edit any field

## Localization

The app supports **Arabic** (default) and **English** languages:

- **Default Language**: Arabic (العربية)
- **Typography**: Cairo font for Arabic, Inter font for English
- **RTL Support**: Automatic right-to-left layout for Arabic
- **Complete Translation**: All UI elements are localized including:
  - App title, menus, and navigation
  - Form labels and placeholders
  - Buttons and action items
  - Meal types (Breakfast, Lunch, Dinner, Snack, Other)
  - Units (kcal, serving, entries)
  - Success/error messages
  - Validation messages
  - Dialogs and snackbars

### Language Toggle
- Available on sign-in, sign-up, and home screens
- Language preference persists across app restarts
- Font automatically switches based on selected language

## Known Limitations

- Images are stored as local assets (not Firebase Storage) to avoid paid tier
- Export/import requires file system access (may not work on all platforms)
- No offline caching beyond Firestore's built-in persistence
- Food images are automatically matched by name (Apple, Banana, Orange, Grape, Rice)
- USDA API requires internet connection for food search

## Future Enhancements

- Push notifications for daily calorie goals
- Character sharing capabilities
- Advanced analytics and charts
- Meal planning features
- Barcode scanning for food items

## License

This project is developed for educational purposes as part of a Mobile Application Development course.

## Author

**Zakaria** - Final Exam Project - Fall 2025

---

For AI usage documentation, see [`AI_INTEGRATION_LOG.md`](AI_INTEGRATION_LOG.md)
