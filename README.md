# Flutter Auth App

A beautiful Flutter authentication app with Login and Register screens, featuring smooth animations and a dummy authentication API.

## Features

- ✨ **Welcome Screen** with plant illustration and smooth animations
- 🔐 **Login Screen** with form validation and dummy API authentication
- 📝 **Register Screen** with complete form validation (UI only)
- 🎨 Clean, modern UI design
- 🔄 Smooth page transitions and animations
- ✅ Form validation
- 🌐 Social login buttons (UI only)

## Screenshots

The app includes three main screens:
1. Welcome Screen - Landing page with Login/Register options
2. Login Screen - Email/password authentication
3. Register Screen - User registration form

## Project Structure

```
lib/
├── main.dart                 # App entry point and routing
├── screens/
│   ├── welcome_screen.dart   # Welcome/landing screen
│   ├── login_screen.dart     # Login screen with API integration
│   └── register_screen.dart  # Register screen (UI only)
└── services/
    └── auth_service.dart     # Dummy authentication service
```

## Packages/Libraries Used

**No external packages required!** This app uses only Flutter's built-in packages:
- `flutter/material.dart` - Material Design widgets
- `flutter/cupertino.dart` - iOS-style widgets (if needed)

The app uses **pure Flutter** with no third-party dependencies for a lightweight implementation.

## Setup Instructions

1. **Clone or download this project**

2. **Navigate to the project directory**
   ```bash
   cd flutter_auth_app
   ```

3. **Get Flutter dependencies**
   ```bash
   flutter pub get
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## Dummy Login API

The app includes a dummy authentication service that simulates API calls:

### Test Credentials
- **Email:** `test@example.com`
- **Password:** `password123`

### Alternative Login
The dummy API will also accept any email (containing @) with a password of 6+ characters.

### API Behavior
- Simulates 2-second network delay
- Returns success/failure responses
- Generates dummy JWT tokens
- No actual backend required

## Routes

The app uses named routes for navigation:
- `/` - Welcome Screen (initial route)
- `/login` - Login Screen
- `/register` - Register Screen

## Customization

### Colors
Main colors used in the app:
- Primary: `#4FC3F7` (Light Blue)
- Secondary: `#1E1E1E` (Dark Gray/Black)
- Background: White
- Accent: Various grays for text and borders

### Fonts
The app uses the default system font. To use custom fonts like Poppins:
1. Download Poppins font from Google Fonts
2. Create a `fonts/` folder in the root directory
3. Add font files to the folder
4. Uncomment the fonts section in `pubspec.yaml`
5. Run `flutter pub get`

### Animations
All animations use Flutter's built-in animation controllers:
- Fade animations for smooth appearance
- Slide animations for content entrance
- Duration: 800-1200ms with ease curves

## How It Works

### Welcome Screen
- Displays plant illustration using custom painter
- Two buttons: Login and Register
- "Continue as guest" option
- Smooth fade and slide animations on load

### Login Screen
- Email and password form fields
- Real-time validation
- Password visibility toggle
- "Forgot Password" button
- Calls dummy API on login
- Social login buttons (Facebook, Google, Apple)
- Link to Register screen

### Register Screen
- Username, email, password, and confirm password fields
- Form validation with error messages
- Password visibility toggles
- Success message on registration
- Social register buttons
- Link to Login screen

### Authentication Service
- `login(email, password)` - Validates credentials and returns user data
- 2-second simulated delay
- Returns success/failure with appropriate messages
- No actual backend or database needed

## Development Notes

- All screens use `SingleTickerProviderStateMixin` for animations
- Form validation is handled with `GlobalKey<FormState>`
- TextEditingControllers manage input fields
- Navigation uses `Navigator.pushNamed()` for route management
- Responsive design adapts to different screen sizes

## Next Steps (Optional Enhancements)

To extend this app, you could:
1. Add a Home screen after successful login
2. Implement persistent storage (SharedPreferences)
3. Connect to a real authentication API
4. Add forgot password functionality
5. Implement social login integration
6. Add biometric authentication
7. Create user profile screens
8. Add email verification flow

## License

This is a sample project for educational purposes. Feel free to use and modify as needed.

## Support

For Flutter documentation and resources:
- [Flutter Official Docs](https://docs.flutter.dev/)
- [Material Design Guidelines](https://material.io/design)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

---

**Note:** This is a UI/demo project with a dummy authentication API. For production use, replace the `AuthService` with actual API calls to your backend.
