# Cromp - Shoe Store App

A modern Flutter shoe store application built with **MVI Clean Architecture** and **BLoC** state management pattern.

## 🏗️ Architecture

This project follows **MVI (Model-View-Intent) Clean Architecture** with three main layers:

### 1. **Presentation Layer** (`lib/presentation/`)
- **Pages**: UI screens for the app
  - `splash/` - Splash screen with animations
  - `onboarding/` - Onboarding flow
  - `auth/` - Login and registration
  - `home/` - Main home screen with product grid
  - `product/` - Product detail page
  - `favorites/` - Favorites list
  - `cart/` - Shopping cart
  - `profile/` - User profile and settings

- **Widgets**: Reusable custom components
  - `custom_button.dart` - Customizable button with multiple types
  - `custom_text_field.dart` - Text input with validation
  - `product_card.dart` - Product display card
  - `category_chip.dart` - Category selection chip
  - `custom_app_bar.dart` - Custom app bar
  - `search_bar_widget.dart` - Search bar with filter

- **BLoC**: State management
  - `theme/` - Theme management (light/dark mode)

### 2. **Domain Layer** (`lib/domain/`)
- **Entities**: Core business models
  - `product.dart` - Product entity
  - `user.dart` - User entity
  - `cart_item.dart` - Cart item entity
  - `category.dart` - Category entity

### 3. **Data Layer** (`lib/data/`)
- Ready for implementation of:
  - Repositories
  - Data sources (Remote & Local)
  - Models (DTOs)

### 4. **Core** (`lib/core/`)
- **Theme**: Complete theming system
  - `app_colors.dart` - Color palette for light/dark themes
  - `app_text_styles.dart` - Typography system
  - `app_theme.dart` - Material theme configuration

- **Error Handling**
  - `failures.dart` - Failure types
  - `exceptions.dart` - Exception types

- **Use Cases**
  - `usecase.dart` - Base use case interface

- **Utils**
  - `validators.dart` - Form validation utilities
  - `app_constants.dart` - App-wide constants

## 🎨 Features

### ✅ Implemented
- **Splash Screen** with smooth animations
- **Onboarding Flow** with 3 screens
- **Authentication**
  - Login page with email/password
  - Registration with validation
  - Social login UI (Google, Apple)
- **Home Screen**
  - Search functionality
  - Category filtering
  - Product grid with cards
  - Featured products section
- **Product Details**
  - Image gallery
  - Size selection
  - Color selection
  - Quantity picker
  - Add to cart
- **Favorites** - Wishlist management
- **Shopping Cart**
  - Item management
  - Quantity adjustment
  - Price calculation
- **Profile**
  - User information
  - Settings
  - Theme toggle (Light/Dark)
  - Logout
- **Theme System**
  - Light and Dark themes
  - Persistent theme selection
  - Smooth theme transitions

### 🎯 Custom Widgets
All widgets are fully customizable and theme-aware:
- **CustomButton** - 4 types (primary, secondary, outline, text)
- **CustomTextField** - With validation and icons
- **ProductCard** - With badges, ratings, favorites
- **CategoryChip** - Selectable category chips
- **SearchBarWidget** - Search with filter button
- **CustomAppBar** - Flexible app bar

## 🎨 Theme System

The app includes a comprehensive theme system with:
- **Light Theme** - Clean and modern
- **Dark Theme** - OLED-friendly dark colors
- **Persistent Storage** - Theme preference saved
- **Dynamic Switching** - Toggle from profile or home

### Color Palette
- **Primary**: Blue (#5B9EE1)
- **Secondary**: Purple (#48319D)
- **Accent**: Red (#FF6B6B)
- **Success**: Green (#10B981)
- **Error**: Red (#DC2626)
- **Warning**: Orange (#F59E0B)

## 📦 Dependencies

### State Management
- `flutter_bloc: ^8.1.3` - BLoC pattern implementation
- `equatable: ^2.0.5` - Value equality

### Functional Programming
- `dartz: ^0.10.1` - Functional programming (Either, Option)

### Dependency Injection
- `get_it: ^7.6.4` - Service locator
- `injectable: ^2.3.2` - Code generation for DI

### Network
- `dio: ^5.4.0` - HTTP client

### Local Storage
- `shared_preferences: ^2.2.2` - Key-value storage

### UI Components
- `cached_network_image: ^3.3.0` - Image caching
- `flutter_svg: ^2.0.9` - SVG support

### Utils
- `intl: ^0.18.1` - Internationalization

### Dev Dependencies
- `build_runner: ^2.4.6` - Code generation
- `injectable_generator: ^2.4.1` - DI code generation
- `freezed: ^2.4.5` - Immutable classes
- `json_serializable: ^6.7.1` - JSON serialization

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   ├── error/
│   │   ├── exceptions.dart
│   │   └── failures.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   └── app_theme.dart
│   ├── usecases/
│   │   └── usecase.dart
│   └── utils/
│       └── validators.dart
├── domain/
│   └── entities/
│       ├── cart_item.dart
│       ├── category.dart
│       ├── product.dart
│       └── user.dart
├── presentation/
│   ├── bloc/
│   │   └── theme/
│   │       ├── theme_bloc.dart
│   │       ├── theme_event.dart
│   │       └── theme_state.dart
│   ├── pages/
│   │   ├── auth/
│   │   │   ├── login_page.dart
│   │   │   └── register_page.dart
│   │   ├── cart/
│   │   │   └── cart_page.dart
│   │   ├── favorites/
│   │   │   └── favorites_page.dart
│   │   ├── home/
│   │   │   └── home_page.dart
│   │   ├── onboarding/
│   │   │   └── onboarding_page.dart
│   │   ├── product/
│   │   │   └── product_detail_page.dart
│   │   ├── profile/
│   │   │   └── profile_page.dart
│   │   └── splash/
│   │       └── splash_page.dart
│   └── widgets/
│       ├── category_chip.dart
│       ├── custom_app_bar.dart
│       ├── custom_button.dart
│       ├── custom_text_field.dart
│       ├── product_card.dart
│       └── search_bar_widget.dart
└── main.dart
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK (3.9.2 or higher)

### Installation

1. **Clone the repository**
   ```bash
   cd /Users/ahsanraza/StudioProjects/cromp_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Screens Flow

1. **Splash Screen** → Auto-navigates after 3 seconds
2. **Onboarding** → 3 screens with skip option
3. **Login/Register** → Authentication flow
4. **Home** → Main app with bottom navigation
   - Home (Product listing)
   - Favorites
   - Cart
   - Profile

## 🎯 Next Steps

### To Complete the App:
1. **Add Assets**
   - Place product images in `assets/images/`
   - Add icons in `assets/icons/`
   - Add SVG files in `assets/svg/`

2. **Implement Data Layer**
   - Create repositories
   - Add API integration
   - Implement local caching

3. **Add More BLoCs**
   - Products BLoC
   - Cart BLoC
   - Favorites BLoC
   - Auth BLoC

4. **Add Use Cases**
   - Get Products
   - Add to Cart
   - Manage Favorites
   - User Authentication

5. **Testing**
   - Unit tests for BLoCs
   - Widget tests
   - Integration tests

## 🎨 Customization

### Changing Colors
Edit `lib/core/theme/app_colors.dart` to customize the color palette.

### Changing Typography
Edit `lib/core/theme/app_text_styles.dart` to modify text styles.

### Adding Custom Fonts
1. Add font files to `assets/fonts/`
2. Update `pubspec.yaml`:
   ```yaml
   fonts:
     - family: YourFont
       fonts:
         - asset: assets/fonts/YourFont-Regular.ttf
         - asset: assets/fonts/YourFont-Bold.ttf
           weight: 700
   ```

## 📝 Code Style

- Follow Flutter/Dart style guide
- Use meaningful variable names
- Add comments for complex logic
- Keep widgets small and focused
- Use const constructors where possible

## 🤝 Contributing

This is a template project. Feel free to:
- Add new features
- Improve existing code
- Fix bugs
- Enhance UI/UX

## 📄 License

This project is created for educational purposes.

---

**Built with ❤️ using Flutter & BLoC**
