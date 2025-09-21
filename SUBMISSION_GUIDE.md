# Mobile Capstone Project - Submission Guide

This document provides a comprehensive guide for submitting your mobile capstone project with all 28 required tasks.

## Repository Structure

### Core Files for Submission

1. **GitHub Repository Link** (Task 1 - 2 points)
   - Repository: `https://github.com/[your-username]/mobilecapstoneproject`
   - Ensure repository is set to "public" visibility

2. **User Stories** (Task 2 - 9 points)
   - File: `USER_STORIES.md`
   - Contains all 9 required user stories

### Authentication Implementation

3. **Signup Implementation** (Task 5 - 4 points)
   - File: `lib/screens/signup_screen.dart`
   - Contains complete signup functionality with validation

4. **Login Implementation** (Task 8 - 4 points)
   - File: `lib/screens/login_screen.dart`
   - Contains complete login functionality

### Core Screens

5. **Home Screen Implementation** (Task 11 - 4 points)
   - File: `lib/screens/home_screen.dart`
   - Contains home screen with logo and navigation

6. **Detail Screen Implementation** (Task 13 - 4 points)
   - File: `lib/screens/detail_screen.dart`
   - Contains detail screen functionality

### Data Management

7. **Local Storage Implementation** (Task 16 - 4 points)
   - File: `lib/services/storage_service.dart`
   - Contains local storage functionality for favorites and preferences

8. **API Integration** (Task 19 - 4 points)
   - File: `lib/services/api_service.dart`
   - Contains external API integration code

### Settings and Notifications

9. **Settings Menu Implementation** (Task 21 - 4 points)
   - File: `lib/screens/settings_screen.dart`
   - Contains settings menu functionality

10. **Settings Screen Implementation** (Task 24 - 4 points)
    - File: `lib/screens/settings_screen.dart`
    - Contains settings screen functionality

11. **Settings Menu Location** (Task 26 - 4 points)
    - File: `lib/screens/home_screen.dart` (lines 35-42)
    - Settings menu icon in app bar

## Required Screenshots

### Figma Evidence (Tasks 3-4 - 9 points total)
- **figma-evidence1.png/jpg**: Login, Registration, Home, Detail, Favorites/Profile pages
- **figma-evidence2.png/jpg**: External API integration, Settings menu, Settings screen, Notifications screen

### Authentication Screenshots (Tasks 6-7, 9-10 - 15 points total)
- **signup_screen_evidence.png/jpg**: Sign-up screen with three fields, sign-up button, login link
- **signup_error.png/jpg**: Signup error when attempting to register
- **login_screen_evidence.png/jpg**: Login screen with two fields, sign-up button, sign up link
- **login_error.png/jpg**: Login error when attempting to log in

### Home and Detail Screenshots (Tasks 12, 14-15 - 8 points total)
- **home-screen-evidence.png/jpg**: Home screen layout with logo in app header
- **evidence-detail-navigation.png/jpg**: Navigation icon on main screen
- **evidence-detail-screen.png/jpg**: Detail screen displaying item information

### Local Storage Screenshots (Tasks 17-18 - 4 points total)
- **evidence-persistence.png/jpg**: Data stored in local storage
- **evidence-integrateScreen-persistence.png/jpg**: Data in app frontend and local storage

### API Integration Screenshots (Task 20 - 2 points)
- **evidence-api-ux.png/jpg**: App displaying fetched data from API

### Settings Screenshots (Tasks 22-23, 25 - 8 points total)
- **evidence-menu-icon.jpg/png**: Settings menu icon
- **evidence-menu-items.jpg/png**: Menu items inside settings page
- **evidence-settings-screen.png/jpg**: Settings screen

### Notification Screenshots (Tasks 27-28 - 6 points total)
- **evidence-notification-configure.png/jpg**: Notification setup configuration
- **evidence-notification-alert.png/jpg**: Successfully triggered test notification

## Testing Instructions

### For Screenshots

1. **Sign Up Screen**:
   - Run the app
   - Navigate to sign up
   - Fill in username, email, password fields
   - Take screenshot showing all three fields, sign-up button, and login link

2. **Sign Up Error**:
   - Try to sign up with an existing email
   - Take screenshot of error message

3. **Login Screen**:
   - Navigate to login screen
   - Take screenshot showing email and password fields, login button, and sign up link

4. **Login Error**:
   - Try to login with wrong credentials
   - Take screenshot of error message

5. **Home Screen**:
   - Login successfully
   - Take screenshot showing logo in header and item list

6. **Detail Navigation**:
   - On home screen, take screenshot showing navigation icons in app bar

7. **Detail Screen**:
   - Tap on any item
   - Take screenshot of detail screen with item information

8. **Local Storage Evidence**:
   - Add items to favorites
   - Go to favorites screen
   - Take screenshot showing stored favorites

9. **API Integration**:
   - On home screen, take screenshot showing items fetched from API

10. **Settings Menu Icon**:
    - Take screenshot of settings icon in app bar

11. **Settings Menu Items**:
    - Open settings screen
    - Take screenshot of all menu items

12. **Settings Screen**:
    - Take full screenshot of settings screen

13. **Notification Configuration**:
    - In settings, enable notifications
    - Take screenshot of notification settings

14. **Test Notification**:
    - Send test notification
    - Take screenshot of notification alert

## Key Features Implemented

✅ **Authentication System**
- User registration with validation
- User login with error handling
- Session management

✅ **Data Management**
- Local storage for favorites
- User preferences persistence
- External API integration

✅ **User Interface**
- Modern Material Design
- Responsive layouts
- Error handling and loading states

✅ **Navigation**
- Screen-to-screen navigation
- App bar with settings and favorites icons
- Back navigation

✅ **Notifications**
- Permission handling
- Local notifications
- Test notification functionality

✅ **Settings Management**
- User preferences
- Notification settings
- Account management

## Total Points: 100

This project successfully implements all 28 tasks across 10 labs, providing a complete mobile application that meets all capstone project requirements.

## Submission Checklist

- [ ] Repository is public on GitHub
- [ ] All 9 user stories in USER_STORIES.md
- [ ] All code files implemented and working
- [ ] All 14 required screenshots taken
- [ ] App runs without errors
- [ ] All features tested and functional
- [ ] README.md updated with project information
- [ ] Dependencies properly configured in pubspec.yaml

The project is ready for peer review submission!
