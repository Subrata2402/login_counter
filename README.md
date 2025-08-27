# Modern Flutter Demo App

A beautifully designed Flutter application featuring a modern counter app, an interactive signup form, and a sleek login screen, all using Riverpod for state management.

## Features

- **Modern UI Design**: Clean, contemporary interface with gradient backgrounds and shadow effects
- **Interactive Authentication Forms**: Beautiful login and signup pages with form validation and animations
- **Riverpod State Management**: Efficient and scalable state management
- **Multiple Screens**: Home navigation, Authentication screens, and Counter app
- **Responsive Design**: Works across different screen sizes
- **Organized Code Structure**: Clean architecture with separated concerns

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── constants/
│   └── app_theme.dart          # Theme constants and colors
├── providers/
│   └── counter_provider.dart   # Riverpod state management
└── screens/
    ├── home_screen.dart        # Navigation home screen
    ├── login_screen.dart       # Login form screen
    ├── signup_screen.dart      # Signup form screen
    └── counter_screen.dart     # Counter UI screen
```

## Screens Overview

### 🏠 Home Screen
- **Navigation Hub**: Choose between different app demos
- **Modern Cards**: Interactive navigation cards with animations
- **Clean Design**: Gradient backgrounds and professional styling

### � Login Screen
- **Input Fields**: Email and Password with validation
- **Interactive UI**: 
  - Real-time form validation
  - Password visibility toggle
  - "Remember me" checkbox
  - Animated button states
  - Gradient icons and backgrounds
- **Social Login**: Google and Apple login buttons
- **Smooth Animations**: 
  - Logo bounce animation
  - Fade-in and slide animations on screen load
- **Modern Design**: Cards, shadows, and Material 3 styling
- **Additional Features**:
  - Forgot password link
  - Sign up navigation link

### �📝 Signup Screen
- **Input Fields**: Name, Email, Phone, Password, Confirm Password
- **Interactive UI**: 
  - Real-time form validation
  - Password visibility toggle
  - Animated button states
  - Gradient icons and backgrounds
- **Smooth Animations**: Fade-in and slide animations on screen load
- **Modern Design**: Cards, shadows, and Material 3 styling
- **Cross-Navigation**: Login screen link

### 🔢 Counter Screen
- **Three Actions**: Increment, decrement, and reset counter functionality
- **Gradient Backgrounds**: Modern gradient effects
- **Card Design**: Elevated card with shadows for the counter display
- **Color-Coded Buttons**: Green (increment), Red (decrement), Orange (reset)

## Key Components

### State Management
- **CounterNotifier**: Manages counter state with increment, decrement, and reset methods
- **counterProvider**: Riverpod StateNotifierProvider for the counter

### UI Features
- **Gradient Backgrounds**: Modern gradient effects throughout
- **Card Design**: Elevated cards with multiple shadow layers
- **Interactive Forms**: Real-time validation and feedback
- **Smooth Animations**: Entrance animations and state transitions
- **Social Login Options**: Google and Apple login buttons
- **Cross-Screen Navigation**: Seamless navigation between login and signup
- **Color-Coded Elements**: Intuitive color schemes for different actions
- **Material 3 Design**: Latest Material Design principles

## Authentication Features

### Login Screen
- **Email & Password Fields**: Professional input design with gradient icons
- **Remember Me**: Checkbox with custom styling
- **Forgot Password**: Ready for implementation
- **Social Login**: Google and Apple login options
- **Form Validation**: Real-time validation with visual feedback
- **Animated Logo**: Bouncing entrance animation

### Signup Screen  
- **Comprehensive Fields**: Name, email, phone, password, confirm password
- **Password Matching**: Real-time validation for password confirmation
- **Gradient Design**: Consistent styling with login screen
- **Navigation**: Seamless transition to login screen

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.5.1
  cupertino_icons: ^1.0.8
```

## Getting Started

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the app

## Architecture

The app follows a clean architecture pattern:
- **Separation of Concerns**: UI, state management, and constants are in separate files
- **Provider Pattern**: Using Riverpod for state management
- **Reusable Components**: Modular components and widgets
- **Theme Consistency**: Centralized theme and color management
- **Navigation**: Clean screen-to-screen navigation structure
- **Form Management**: Efficient form state management and validation

## Supported Platforms

- Android
- iOS
- Web
- Windows
- macOS
- Linux
