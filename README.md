# Mobile Capstone Project

A comprehensive Flutter mobile application that demonstrates all the required features for the capstone project submission.

## Features

### Authentication
- **Sign Up Screen**: User registration with username, email, and password validation
- **Login Screen**: User authentication with email and password
- **Error Handling**: Proper error messages for failed signup/login attempts

### Core Functionality
- **Home Screen**: Displays items fetched from external API with app logo
- **Detail Screen**: Shows detailed item information with navigation
- **Favorites Screen**: Manages user's favorite items with local storage
- **Settings Screen**: User preferences and app configuration

### Data Management
- **Local Storage**: Persistent storage for user data, favorites, and preferences
- **API Integration**: External API integration using JSONPlaceholder
- **Data Persistence**: User sessions and favorites persist between app launches

### Notifications
- **Notification Service**: Local notifications with permission handling
- **Test Notifications**: Ability to send test notifications from settings

## Project Structure

```
lib/
├── main.dart                 # App entry point with authentication wrapper
├── models/
│   ├── user.dart            # User model
│   └── item.dart            # Item model for API data
├── services/
│   ├── auth_service.dart    # Authentication logic
│   ├── api_service.dart     # External API integration
│   ├── storage_service.dart # Local storage management
│   └── notification_service.dart # Notification handling
└── screens/
    ├── login_screen.dart    # User login interface
    ├── signup_screen.dart   # User registration interface
    ├── home_screen.dart     # Main app screen with items list
    ├── detail_screen.dart   # Item details and favorites
    ├── favorites_screen.dart # User's favorite items
    └── settings_screen.dart # App settings and preferences
```

## Dependencies

- `http: ^1.1.0` - For API calls
- `shared_preferences: ^2.2.2` - For local storage
- `flutter_local_notifications: ^16.3.2` - For notifications
- `permission_handler: ^11.1.0` - For notification permissions

## Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd mobilecapstoneproject
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## User Stories Implementation

The app implements all 9 required user stories:

1. **User Registration** - Sign up with username, email, password
2. **User Login** - Authenticate with email and password
3. **Home Screen Navigation** - Logo and navigation to different features
4. **View Item Details** - Tap items to see detailed information
5. **Save Favorites** - Add/remove items from favorites list
6. **Data Persistence** - Local storage for user data and preferences
7. **External Data Integration** - API integration for item data
8. **Settings Management** - Settings menu and screen
9. **Notifications** - Local notification system

## Screenshots Required for Submission

The app provides all the required screens for the 28 submission tasks:

- Sign up screen with three fields and validation
- Login screen with two fields and error handling
- Home screen with logo and item list
- Detail screen with item information
- Favorites screen with local storage
- Settings screen with notification configuration
- API integration showing fetched data
- Local storage persistence demonstration

## Testing the App

1. **Sign Up**: Create a new account with username, email, and password
2. **Login**: Use the created credentials to log in
3. **Browse Items**: View the list of items fetched from the API
4. **View Details**: Tap on any item to see detailed information
5. **Add to Favorites**: Use the heart icon to add items to favorites
6. **View Favorites**: Access favorites through the heart icon in the app bar
7. **Settings**: Configure notifications and other preferences
8. **Test Notifications**: Send test notifications from the settings screen

## API Integration

The app integrates with JSONPlaceholder API to fetch sample data. If the API is unavailable, the app falls back to mock data to ensure functionality.

## Local Storage

The app uses SharedPreferences to store:
- User authentication state
- User favorites
- App preferences (notifications, dark mode)
- User account information

## Notification System

- Requests notification permissions on first use
- Allows users to enable/disable notifications
- Provides test notification functionality
- Stores notification preferences locally

This project fulfills all requirements for the mobile capstone project submission with 28 tasks across 10 labs.
