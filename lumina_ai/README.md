# Lumina AI - Your Intelligent Marketing Assistant

<div align="center">
  <img src="assets/images/logo.png" alt="Lumina AI Logo" width="120" height="120"/>
  
  [![Flutter](https://img.shields.io/badge/Flutter-3.9.2+-02569B?style=for-the-badge&logo=flutter)](https://flutter.dev/)
  [![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?style=for-the-badge&logo=dart)](https://dart.dev/)
  [![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)
</div>

## 📱 About

**Lumina AI** is a cutting-edge mobile application built with Flutter, designed to serve as an intelligent marketing assistant for businesses and entrepreneurs. The app leverages AI technology to provide personalized marketing strategies, content suggestions, and business growth recommendations.

### ✨ Key Features

- 🤖 **AI-Powered Chat Interface** - Interactive conversations with intelligent marketing suggestions
- 🎨 **Modern Dark Mode** - Beautiful gradient-based UI with smooth animations
- 💳 **Flexible Subscription Plans** - Free, Pro, and Premium tiers with in-app purchases
- 📊 **Usage Analytics** - Track your conversations and credit usage
- 🔐 **Multiple Auth Options** - Email, Google, and Apple Sign-In support
- 📱 **Cross-Platform** - iOS and Android support
- 🎭 **Smooth Animations** - Engaging user experience with flutter_animate
- 🌓 **Theme Switching** - Seamless dark/light mode transitions

## 🏗️ Architecture

This project follows **Clean Architecture** principles with **BLoC** state management:

```
lib/
├── core/
│   ├── constants/          # App-wide constants (colors, strings)
│   ├── theme/              # Theme configurations
│   ├── utils/              # Utility functions
│   ├── network/            # Network configurations
│   └── error/              # Error handling
├── data/
│   ├── models/             # Data models
│   ├── repositories/       # Repository implementations
│   └── datasources/        # Remote & local data sources
├── domain/
│   ├── entities/           # Business entities
│   ├── repositories/       # Repository interfaces
│   └── usecases/           # Business logic
└── presentation/
    ├── bloc/               # BLoC state management
    ├── screens/            # UI screens
    ├── widgets/            # Reusable widgets
    └── routes/             # Navigation
```

### Design Patterns Used

- **BLoC Pattern** - For state management
- **Repository Pattern** - For data abstraction
- **Dependency Injection** - Using get_it and injectable
- **Factory Pattern** - For object creation
- **Observer Pattern** - Through BLoC streams

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.9.2 or higher
- Dart SDK 3.0 or higher
- iOS 12.0+ or Android 5.0+
- Xcode 14+ (for iOS development)
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/lumina_ai.git
   cd lumina_ai
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For development
   flutter run
   
   # For iOS
   flutter run -d ios
   
   # For Android
   flutter run -d android
   ```

4. **Build for production**
   ```bash
   # iOS
   flutter build ios --release
   
   # Android
   flutter build apk --release
   flutter build appbundle --release
   ```

## 📦 Dependencies

### Core Dependencies
- **flutter_bloc** (^8.1.6) - State management
- **equatable** (^2.0.5) - Value equality
- **get_it** (^8.0.2) - Dependency injection
- **dio** (^5.7.0) - HTTP client
- **shared_preferences** (^2.3.3) - Local storage

### UI & Animation
- **flutter_animate** (^4.5.0) - Smooth animations
- **animated_text_kit** (^4.2.2) - Text animations
- **lottie** (^3.1.3) - Lottie animations
- **shimmer** (^3.0.0) - Shimmer effects
- **cached_network_image** (^3.4.1) - Image caching

### Authentication & Payments
- **google_sign_in** (^6.2.2) - Google authentication
- **sign_in_with_apple** (^6.1.3) - Apple authentication
- **flutter_stripe** (^11.2.0) - Payment processing
- **in_app_purchase** (^3.2.1) - In-app purchases

## 🎨 Color Palette

### Dark Mode
- **Primary Gradient**: Purple (#B8A5D4) → Pink (#F5C4C4) → Beige (#F5E6C4)
- **Background**: #0A0A0A
- **Surface**: #1A1A1A
- **Card**: #252525
- **Accent**: #8B7FD8

### Light Mode
- **Primary Gradient**: Light Purple (#E8DFF5) → Light Pink (#FCE1E4) → Light Beige (#FFF4E6)
- **Background**: #FAFAFA
- **Surface**: #FFFFFF
- **Card**: #F5F5F5
- **Accent**: #8B7FD8

## 📱 Screens

1. **Splash Screen** - Animated app intro with gradient background
2. **Authentication**
   - Login Screen
   - Registration Screen
3. **Main App**
   - Chat Screen - AI-powered conversations
   - Subscription Screen - Plan management
   - Profile Screen - User settings and info
4. **Additional**
   - About Screen - App information

## 🔧 Configuration

### Environment Variables
Create a `.env` file in the root directory:

```env
API_BASE_URL=https://api.luminaai.com
STRIPE_PUBLISHABLE_KEY=your_stripe_key
GOOGLE_CLIENT_ID=your_google_client_id
APPLE_CLIENT_ID=your_apple_client_id
```

### Firebase Setup (Optional)
If using Firebase services:
1. Add `google-services.json` (Android) to `android/app/`
2. Add `GoogleService-Info.plist` (iOS) to `ios/Runner/`

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run integration tests
flutter drive --target=test_driver/app.dart
```

## 📊 Performance Optimizations

- **Lazy Loading** - Screens loaded on demand
- **Image Caching** - Reduced network calls
- **State Optimization** - Efficient BLoC usage
- **Widget Rebuilds** - Minimized with const constructors
- **Code Splitting** - Modular architecture

## 🌐 Platform Support

| Platform | Supported | Min Version |
|----------|-----------|-------------|
| iOS      | ✅        | 12.0+       |
| Android  | ✅        | 5.0 (API 21)|
| Web      | 🚧        | Coming Soon |
| Desktop  | 🚧        | Coming Soon |

## 🔐 Security Features

- Secure storage for sensitive data
- API key encryption
- SSL certificate pinning (production)
- JWT token management
- Biometric authentication support

## 📝 Code Generation

This project uses code generation for:
- BLoC boilerplate
- JSON serialization
- Dependency injection

Run generation:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Team

- **Product Owner** - [Your Name]
- **Lead Developer** - [Your Name]
- **UI/UX Designer** - [Designer Name]

## 📞 Support

- Email: support@luminaai.com
- Website: https://www.luminaai.com
- Documentation: https://docs.luminaai.com

## 🗺️ Roadmap

### Phase 1 (Current - POC) ✅
- [x] Core UI implementation
- [x] Authentication flow
- [x] Chat interface
- [x] Subscription management
- [x] Profile management

### Phase 2 (In Progress) 🚧
- [ ] Backend API integration
- [ ] Real AI responses
- [ ] Payment gateway integration
- [ ] Push notifications
- [ ] Analytics integration

### Phase 3 (Planned) 📋
- [ ] Voice input support
- [ ] Offline mode
- [ ] Multi-language support
- [ ] Advanced analytics
- [ ] Web platform support
- [ ] Desktop apps

### Phase 4 (Future) 🔮
- [ ] AI model fine-tuning
- [ ] Custom integrations
- [ ] Enterprise features
- [ ] White-label solution

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- BLoC library contributors
- All open-source package maintainers
- UI/UX inspiration from modern design trends

---

<div align="center">
  Made with ❤️ using Flutter
  
  **Lumina AI** © 2026
</div>
