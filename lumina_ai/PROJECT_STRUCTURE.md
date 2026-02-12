# Lumina AI - Project Structure

## 📁 Directory Structure

```
lumina_ai/
│
├── android/                    # Android-specific code
├── ios/                        # iOS-specific code
├── assets/                     # Static assets
│   ├── images/                 # Image files
│   ├── animations/             # Lottie animations
│   └── icons/                  # App icons
│
├── lib/                        # Main application code
│   │
│   ├── core/                   # Core application components
│   │   ├── constants/          # App-wide constants
│   │   │   ├── app_colors.dart
│   │   │   └── app_strings.dart
│   │   ├── theme/              # Theme configurations
│   │   │   └── app_theme.dart
│   │   ├── utils/              # Utility functions
│   │   ├── network/            # Network configurations
│   │   └── error/              # Error handling
│   │
│   ├── data/                   # Data layer
│   │   ├── models/             # Data models (DTOs)
│   │   ├── repositories/       # Repository implementations
│   │   └── datasources/        # Data sources
│   │       ├── remote/         # API calls
│   │       └── local/          # Local storage
│   │
│   ├── domain/                 # Domain layer (Business Logic)
│   │   ├── entities/           # Business entities
│   │   ├── repositories/       # Repository interfaces
│   │   └── usecases/           # Business use cases
│   │
│   ├── presentation/           # Presentation layer (UI)
│   │   ├── bloc/               # BLoC state management
│   │   │   └── theme/
│   │   │       ├── theme_bloc.dart
│   │   │       ├── theme_event.dart
│   │   │       └── theme_state.dart
│   │   │
│   │   ├── screens/            # App screens
│   │   │   ├── splash/
│   │   │   │   └── splash_screen.dart
│   │   │   ├── auth/
│   │   │   │   ├── login_screen.dart
│   │   │   │   └── register_screen.dart
│   │   │   ├── home/
│   │   │   │   └── home_screen.dart
│   │   │   ├── chat/
│   │   │   │   └── chat_screen.dart
│   │   │   ├── subscription/
│   │   │   │   └── subscription_screen.dart
│   │   │   ├── profile/
│   │   │   │   └── profile_screen.dart
│   │   │   └── about/
│   │   │       └── about_screen.dart
│   │   │
│   │   ├── widgets/            # Reusable widgets
│   │   │   ├── custom_button.dart
│   │   │   ├── custom_text_field.dart
│   │   │   ├── social_login_button.dart
│   │   │   ├── chat_message_bubble.dart
│   │   │   ├── suggestion_card.dart
│   │   │   ├── subscription_card.dart
│   │   │   └── profile_menu_item.dart
│   │   │
│   │   └── routes/             # Navigation/Routing
│   │       └── app_router.dart
│   │
│   └── main.dart               # Application entry point
│
├── test/                       # Unit and widget tests
├── integration_test/           # Integration tests
│
├── pubspec.yaml               # Dependencies configuration
├── analysis_options.yaml      # Lint rules
├── README.md                  # Project documentation
└── PROJECT_STRUCTURE.md       # This file
```

## 🏛️ Architecture Layers

### 1. Core Layer
Contains application-wide utilities and configurations.

**Purpose**: Shared code across all layers

**Components**:
- Constants (colors, strings, API endpoints)
- Theme configurations
- Utility functions
- Error handlers
- Network configurations

### 2. Data Layer
Handles data operations and external data sources.

**Purpose**: Data management and API communication

**Components**:
- **Models**: Data Transfer Objects (DTOs) for API responses
- **Repositories**: Implementation of domain repository interfaces
- **Datasources**: 
  - Remote: API calls using Dio
  - Local: SharedPreferences, Secure Storage

### 3. Domain Layer
Contains business logic and rules.

**Purpose**: Core business logic independent of frameworks

**Components**:
- **Entities**: Pure business objects
- **Repositories**: Abstract interfaces
- **Use Cases**: Single-purpose business operations

### 4. Presentation Layer
Handles UI and user interactions.

**Purpose**: Display data and capture user input

**Components**:
- **BLoC**: State management
- **Screens**: Full-page UI components
- **Widgets**: Reusable UI components
- **Routes**: Navigation configuration

## 🔄 Data Flow

```
User Interaction
      ↓
   Widget
      ↓
    BLoC (Event)
      ↓
   Use Case
      ↓
  Repository Interface
      ↓
Repository Implementation
      ↓
  Data Source
      ↓
External Data (API/Storage)
      ↓
    Model
      ↓
    Entity
      ↓
    BLoC (State)
      ↓
   Widget
      ↓
User Interface Update
```

## 📱 Screen Flow

```
Splash Screen
      ↓
Login Screen ←→ Register Screen
      ↓
Home Screen (Bottom Navigation)
   ├── Chat Screen
   ├── Subscription Screen
   └── Profile Screen
          └── About Screen
```

## 🎨 Design System

### Color System
- **Primary Colors**: Gradient-based (Purple → Pink → Beige)
- **Background Colors**: Dark (#0A0A0A) / Light (#FAFAFA)
- **Surface Colors**: Elevated surfaces for cards
- **Text Colors**: Primary and secondary for hierarchy
- **Accent Colors**: Brand color (#8B7FD8)
- **Semantic Colors**: Success, Error, Warning, Info

### Typography
- **Display**: Large headings (32px, 28px, 24px)
- **Headline**: Section headings (20px)
- **Title**: Subsections (18px)
- **Body**: Regular text (16px, 14px)

### Spacing
- **Small**: 8px
- **Medium**: 16px
- **Large**: 24px
- **XLarge**: 32px

### Border Radius
- **Small**: 12px
- **Medium**: 16px
- **Large**: 20px

## 🔐 State Management

### BLoC Pattern
- **Events**: User actions or system events
- **States**: UI states (loading, success, error)
- **Bloc**: Business logic coordinator

### Example: Theme BLoC
```dart
// Event
ThemeChanged(isDarkMode: true)

// Bloc processes event
// Updates shared preferences
// Emits new state

// State
ThemeState(isDarkMode: true)

// UI rebuilds with new theme
```

## 🧩 Key Components

### Custom Widgets
1. **CustomButton**: Reusable button with loading state
2. **CustomTextField**: Styled input field with validation
3. **SocialLoginButton**: OAuth login buttons
4. **ChatMessageBubble**: Chat message display
5. **SuggestionCard**: Quick action suggestions
6. **SubscriptionCard**: Pricing plan cards
7. **ProfileMenuItem**: Profile menu options

### Screens
1. **SplashScreen**: Animated app intro
2. **LoginScreen**: User authentication
3. **RegisterScreen**: New user registration
4. **HomeScreen**: Main navigation hub
5. **ChatScreen**: AI conversation interface
6. **SubscriptionScreen**: Plan management
7. **ProfileScreen**: User settings
8. **AboutScreen**: App information

## 🔌 External Integrations

### Authentication
- Google Sign-In
- Apple Sign-In
- Email/Password

### Payments
- Stripe (planned)
- In-App Purchases

### Storage
- SharedPreferences (user preferences)
- Secure Storage (tokens, sensitive data)

### Network
- Dio (HTTP client)
- RESTful API communication

## 📊 Performance Considerations

### Optimization Techniques
1. **Const Constructors**: Reduce widget rebuilds
2. **Lazy Loading**: Load screens on demand
3. **Image Caching**: Cache network images
4. **State Optimization**: Selective BLoC rebuilds
5. **Code Splitting**: Modular architecture

### Build Optimization
- Release mode optimizations
- Tree shaking for unused code
- Minification
- Obfuscation

## 🧪 Testing Strategy

### Unit Tests
- Business logic (Use Cases)
- Repository implementations
- Utility functions

### Widget Tests
- Individual widget behavior
- Widget interactions

### Integration Tests
- End-to-end user flows
- Screen navigation
- State management

### Test Structure
```
test/
├── unit/
│   ├── core/
│   ├── data/
│   └── domain/
├── widget/
│   └── presentation/
└── integration/
    └── flows/
```

## 🚀 Development Workflow

1. **Feature Branch**: Create from main
2. **Development**: Implement feature
3. **Testing**: Write and run tests
4. **Code Review**: PR review
5. **Merge**: Merge to main
6. **Deploy**: CI/CD pipeline

## 📝 Naming Conventions

### Files
- **Screens**: `{name}_screen.dart`
- **Widgets**: `{name}_widget.dart` or `{name}.dart`
- **BLoCs**: `{name}_bloc.dart`, `{name}_event.dart`, `{name}_state.dart`
- **Models**: `{name}_model.dart`
- **Repositories**: `{name}_repository.dart`

### Classes
- **PascalCase**: `MyClassName`
- **Descriptive**: Clear purpose indication

### Variables
- **camelCase**: `myVariableName`
- **Private**: `_myPrivateVariable`

### Constants
- **camelCase**: `myConstant`
- **All caps for environment**: `API_KEY`

## 🎯 Best Practices

1. **Single Responsibility**: One class, one purpose
2. **DRY**: Don't Repeat Yourself
3. **KISS**: Keep It Simple, Stupid
4. **SOLID Principles**: Follow all five principles
5. **Clean Code**: Readable and maintainable
6. **Documentation**: Comment complex logic
7. **Type Safety**: Use strong typing
8. **Error Handling**: Proper try-catch blocks
9. **Null Safety**: Handle nullability correctly
10. **Performance**: Profile and optimize

## 🔄 Git Workflow

### Branch Naming
- `feature/feature-name`
- `bugfix/bug-description`
- `hotfix/critical-fix`
- `refactor/refactor-description`

### Commit Messages
```
type(scope): subject

body

footer
```

**Types**: feat, fix, docs, style, refactor, test, chore

### Example
```
feat(auth): add Google sign-in functionality

Implemented Google OAuth authentication flow
with proper error handling and loading states

Closes #123
```

## 📚 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [BLoC Documentation](https://bloclibrary.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)

---

**Last Updated**: February 9, 2026
**Version**: 1.0.0
