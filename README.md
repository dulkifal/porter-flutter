# Porter Clone App

A high-fidelity Flutter clone of the Porter delivery app's UI, featuring authentication, state management, and modern coding standards.

## 📱 Features

-   **Authentication**:
    -   Secure Login using `dummyjson.com` API.
    -   JWT Token management using `SharedPreferences`.
    -   Custom Error Handling (`AuthException`).
    -   Automatic session persistence.
    -   Logout functionality.
    
-   **Modern UI/UX**:
    -   **Home Screen**: Custom App Bar, Pill-shaped Tab Indicator, and Bottom Navigation.
    -   **Login Screen**: Stylish gradient background, clean typography (Google Fonts), and smooth inputs.
    -   **In-Transit View**: Custom empty state illustration and action buttons.
    -   **Responsive**: Adaptive layout handling different screen sizes.

-   **Architecture**:
    -   **Feature-First Structure**: Code organized by features (`auth`, `home`) for scalability.
    -   **State Management**: Uses `Provider` for clean definition of business logic.
    -   **Clean Code**:
        -   Constants for strings and assets.
        -   Extracted widgets for modularity.
        -   Strong typing and model classes.

## 🛠️ Tech Stack

-   **Framework**: Flutter 3.x
-   **Language**: Dart
-   **State Management**: Provider
-   **Networking**: HTTP
-   **Fonts**: Google Fonts (Manrope)
-   **Storage**: Shared Preferences
-   **Linting**: Flutter Analysis Defaults

## 🚀 Getting Started

### Prerequisites

-   Fluuter SDK installed (latest stable version recommended).
-   Dart SDK.

### Installation

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/yourusername/porter-flutter.git
    cd porter-flutter
    ```

2.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run the App**:
    ```bash
    flutter run
    ```

### 🔑 Test Credentials 

The app uses `dummyjson.com` authentication. You can use any valid user from their database, or the default test user:

-   **Username**: `kminchelle`
-   **Password**: `0lelplR`

## 📁 Project Structure

```
lib/
├── core/                   # Core utilities (Constants, Colors, Theme)
├── features/               # Feature-based modules
│   ├── auth/               # Authentication feature
│   │   ├── models/         # User model
│   │   ├── providers/      # Auth state management
│   │   ├── screens/        # Login UI
│   │   └── services/       # API integration
│   └── home/               # Home screen feature
│       ├── screens/        # Main & Home UI
│       └── widgets/        # Extracted widgets (InTransitView)
├── main.dart               # Entry point
```

## 🧪 Testing

Run standard Flutter tests and analysis:

```bash
flutter analyze
flutter test
```

## 📄 License

This project is for educational purposes as a UI clone.
