# Lumina AI - Implementation Guide

## 📋 Table of Contents

1. [Getting Started](#getting-started)
2. [Phase 1: POC (Completed)](#phase-1-poc-completed)
3. [Phase 2: Backend Integration](#phase-2-backend-integration)
4. [Phase 3: Production Features](#phase-3-production-features)
5. [Phase 4: Advanced Features](#phase-4-advanced-features)
6. [API Integration](#api-integration)
7. [Payment Integration](#payment-integration)
8. [Authentication Setup](#authentication-setup)
9. [Deployment](#deployment)

---

## Getting Started

### Prerequisites Checklist
- [ ] Flutter SDK 3.9.2+ installed
- [ ] Xcode 14+ (for iOS)
- [ ] Android Studio/SDK (for Android)
- [ ] Git installed
- [ ] IDE (VS Code/Android Studio) with Flutter plugins
- [ ] Firebase account (for authentication & analytics)
- [ ] Stripe account (for payments)

### Initial Setup
```bash
# Clone and setup
git clone <repository-url>
cd lumina_ai
flutter pub get
flutter run
```

---

## Phase 1: POC (Completed) ✅

### Completed Features

#### 1. Core UI Implementation
- [x] Splash screen with animations
- [x] Login/Register screens
- [x] Home screen with bottom navigation
- [x] Chat interface
- [x] Subscription management UI
- [x] Profile screen
- [x] About screen

#### 2. State Management
- [x] BLoC pattern setup
- [x] Theme management (Dark/Light mode)
- [x] Local storage for preferences

#### 3. UI/UX
- [x] Modern gradient design
- [x] Smooth animations
- [x] Responsive layouts
- [x] Custom widgets library

---

## Phase 2: Backend Integration

### 2.1 API Setup

#### Create API Client
```dart
// lib/core/network/dio_client.dart
import 'package:dio/dio.dart';

class DioClient {
  static const String baseUrl = 'https://api.luminaai.com';
  
  late final Dio _dio;
  
  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    
    _dio.interceptors.add(AuthInterceptor());
    _dio.interceptors.add(LoggingInterceptor());
  }
  
  Dio get dio => _dio;
}
```

#### Create API Endpoints
```dart
// lib/data/datasources/remote/ai_api.dart
abstract class AiApi {
  Future<ChatResponse> sendMessage(String message);
  Future<List<SuggestionModel>> getSuggestions();
  Future<UsageStats> getUsageStats();
}
```

### 2.2 Authentication Integration

#### Google Sign-In
```dart
// lib/domain/usecases/google_sign_in_usecase.dart
class GoogleSignInUseCase {
  final AuthRepository repository;
  
  GoogleSignInUseCase(this.repository);
  
  Future<Either<Failure, User>> call() async {
    try {
      final GoogleSignInAccount? googleUser = 
          await GoogleSignIn().signIn();
      
      if (googleUser == null) {
        return Left(AuthFailure('Sign in cancelled'));
      }
      
      final GoogleSignInAuthentication googleAuth = 
          await googleUser.authentication;
      
      // Send token to backend
      return await repository.signInWithGoogle(
        googleAuth.idToken!,
        googleAuth.accessToken!,
      );
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }
}
```

#### Apple Sign-In
```dart
// lib/domain/usecases/apple_sign_in_usecase.dart
class AppleSignInUseCase {
  final AuthRepository repository;
  
  AppleSignInUseCase(this.repository);
  
  Future<Either<Failure, User>> call() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      
      return await repository.signInWithApple(
        credential.identityToken!,
        credential.authorizationCode!,
      );
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }
}
```

### 2.3 Chat Integration

#### Create Chat BLoC
```dart
// lib/presentation/bloc/chat/chat_bloc.dart
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final SendMessageUseCase sendMessageUseCase;
  final GetChatHistoryUseCase getChatHistoryUseCase;
  
  ChatBloc({
    required this.sendMessageUseCase,
    required this.getChatHistoryUseCase,
  }) : super(ChatInitial()) {
    on<SendMessage>(_onSendMessage);
    on<LoadChatHistory>(_onLoadChatHistory);
  }
  
  Future<void> _onSendMessage(
    SendMessage event,
    Emitter<ChatState> emit,
  ) async {
    emit(ChatLoading());
    
    final result = await sendMessageUseCase(event.message);
    
    result.fold(
      (failure) => emit(ChatError(failure.message)),
      (response) => emit(ChatLoaded(response)),
    );
  }
}
```

#### Implement API Call
```dart
// lib/data/repositories/chat_repository_impl.dart
class ChatRepositoryImpl implements ChatRepository {
  final AiApi aiApi;
  
  ChatRepositoryImpl(this.aiApi);
  
  @override
  Future<Either<Failure, ChatResponse>> sendMessage(
    String message,
  ) async {
    try {
      final response = await aiApi.sendMessage(message);
      return Right(response.toEntity());
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? 'Server error'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
```

### 2.4 Subscription Integration

#### In-App Purchase Setup

##### iOS Setup
1. Create products in App Store Connect
2. Add StoreKit configuration file
3. Test with sandbox accounts

```dart
// lib/data/datasources/local/in_app_purchase_service.dart
class InAppPurchaseService {
  final InAppPurchase _iap = InAppPurchase.instance;
  
  Future<void> initialize() async {
    final available = await _iap.isAvailable();
    if (!available) {
      throw Exception('In-app purchases not available');
    }
    
    // Listen to purchase updates
    _iap.purchaseStream.listen(_handlePurchaseUpdate);
  }
  
  Future<void> purchaseSubscription(String productId) async {
    final ProductDetailsResponse response = 
        await _iap.queryProductDetails({productId});
    
    if (response.productDetails.isEmpty) {
      throw Exception('Product not found');
    }
    
    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: response.productDetails.first,
    );
    
    await _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }
}
```

##### Android Setup
1. Create products in Google Play Console
2. Add billing library dependency
3. Test with test accounts

---

## Phase 3: Production Features

### 3.1 Push Notifications

#### Firebase Cloud Messaging
```yaml
# pubspec.yaml
dependencies:
  firebase_messaging: ^15.0.0
  flutter_local_notifications: ^18.0.0
```

```dart
// lib/core/services/notification_service.dart
class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  
  Future<void> initialize() async {
    // Request permission
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    
    // Get FCM token
    final token = await _messaging.getToken();
    print('FCM Token: $token');
    
    // Handle messages
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onBackgroundMessage(_handleBackgroundMessage);
  }
}
```

### 3.2 Analytics Integration

```dart
// lib/core/analytics/analytics_service.dart
class AnalyticsService {
  void logEvent(String name, Map<String, dynamic> parameters) {
    // Log to multiple analytics platforms
    _logToFirebase(name, parameters);
    _logToMixpanel(name, parameters);
  }
  
  void logScreenView(String screenName) {
    logEvent('screen_view', {'screen_name': screenName});
  }
  
  void logPurchase(String productId, double amount) {
    logEvent('purchase', {
      'product_id': productId,
      'amount': amount,
      'currency': 'USD',
    });
  }
}
```

### 3.3 Error Tracking

```dart
// lib/core/error/error_tracker.dart
class ErrorTracker {
  static void initialize() {
    FlutterError.onError = (details) {
      _logError(details.exception, details.stack);
    };
    
    PlatformDispatcher.instance.onError = (error, stack) {
      _logError(error, stack);
      return true;
    };
  }
  
  static void _logError(dynamic error, StackTrace? stack) {
    // Log to Crashlytics or Sentry
    print('Error: $error');
    print('Stack: $stack');
  }
}
```

---

## Phase 4: Advanced Features

### 4.1 Voice Input
```dart
// lib/features/voice/voice_input_service.dart
class VoiceInputService {
  final speech_to_text.SpeechToText _speech = 
      speech_to_text.SpeechToText();
  
  Future<String?> startListening() async {
    final available = await _speech.initialize();
    if (!available) return null;
    
    String result = '';
    await _speech.listen(
      onResult: (val) => result = val.recognizedWords,
    );
    
    return result;
  }
}
```

### 4.2 Offline Mode
```dart
// lib/data/datasources/local/local_database.dart
class LocalDatabase {
  late Box<ChatMessage> chatBox;
  
  Future<void> initialize() async {
    await Hive.initFlutter();
    chatBox = await Hive.openBox<ChatMessage>('chats');
  }
  
  Future<void> saveMessage(ChatMessage message) async {
    await chatBox.add(message);
  }
  
  List<ChatMessage> getAllMessages() {
    return chatBox.values.toList();
  }
}
```

### 4.3 Multi-language Support
```yaml
# pubspec.yaml
dependencies:
  flutter_localizations:
    sdk: flutter
  intl: ^0.20.1
```

```dart
// lib/l10n/app_en.arb
{
  "appName": "Lumina AI",
  "welcome": "Welcome to Lumina AI",
  "login": "Login"
}

// lib/l10n/app_es.arb
{
  "appName": "Lumina AI",
  "welcome": "Bienvenido a Lumina AI",
  "login": "Iniciar sesión"
}
```

---

## API Integration

### Backend API Endpoints

#### Authentication
```
POST /api/v1/auth/login
POST /api/v1/auth/register
POST /api/v1/auth/google
POST /api/v1/auth/apple
POST /api/v1/auth/refresh
POST /api/v1/auth/logout
```

#### Chat
```
POST /api/v1/chat/message
GET /api/v1/chat/history
DELETE /api/v1/chat/history
GET /api/v1/chat/suggestions
```

#### Subscription
```
GET /api/v1/subscriptions
POST /api/v1/subscriptions/purchase
GET /api/v1/subscriptions/current
POST /api/v1/subscriptions/cancel
POST /api/v1/subscriptions/validate-coupon
```

#### User
```
GET /api/v1/user/profile
PUT /api/v1/user/profile
GET /api/v1/user/usage
GET /api/v1/user/purchase-history
```

### API Models
```dart
// lib/data/models/chat_response_model.dart
@JsonSerializable()
class ChatResponseModel {
  final String id;
  final String message;
  final DateTime timestamp;
  final int creditsUsed;
  
  ChatResponseModel({
    required this.id,
    required this.message,
    required this.timestamp,
    required this.creditsUsed,
  });
  
  factory ChatResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ChatResponseModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$ChatResponseModelToJson(this);
}
```

---

## Payment Integration

### Stripe Setup

1. **Create Stripe Account**
2. **Get API Keys** (Test & Production)
3. **Add to Environment**

```dart
// lib/core/services/payment_service.dart
class PaymentService {
  static const String publishableKey = 'pk_test_...';
  
  Future<void> initialize() async {
    Stripe.publishableKey = publishableKey;
  }
  
  Future<void> createSubscription(String priceId) async {
    // Create payment intent on backend
    final response = await _api.createPaymentIntent(priceId);
    
    // Confirm payment
    await Stripe.instance.confirmPayment(
      paymentIntentClientSecret: response.clientSecret,
    );
  }
}
```

---

## Authentication Setup

### Firebase Authentication

1. **Create Firebase Project**
2. **Enable Auth Methods**
   - Email/Password
   - Google
   - Apple
3. **Download Config Files**
   - `google-services.json` (Android)
   - `GoogleService-Info.plist` (iOS)

### Configuration
```dart
// lib/core/firebase/firebase_config.dart
class FirebaseConfig {
  static Future<void> initialize() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }
}
```

---

## Deployment

### iOS Deployment

#### 1. Prepare App
```bash
flutter build ios --release
```

#### 2. Archive in Xcode
- Open `ios/Runner.xcworkspace`
- Select "Any iOS Device"
- Product → Archive

#### 3. Upload to App Store Connect
- Window → Organizer
- Select archive
- Distribute App

### Android Deployment

#### 1. Create Keystore
```bash
keytool -genkey -v -keystore release-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias lumina-ai
```

#### 2. Configure Signing
```properties
# android/key.properties
storePassword=<password>
keyPassword=<password>
keyAlias=lumina-ai
storeFile=release-keystore.jks
```

#### 3. Build Release
```bash
flutter build appbundle --release
```

#### 4. Upload to Play Console
- Create app in Play Console
- Upload AAB file
- Complete store listing
- Submit for review

---

## Testing Checklist

### Unit Tests
- [ ] Repository tests
- [ ] Use case tests
- [ ] Model serialization tests

### Widget Tests
- [ ] Screen widget tests
- [ ] Custom widget tests
- [ ] Navigation tests

### Integration Tests
- [ ] Auth flow
- [ ] Chat flow
- [ ] Subscription flow
- [ ] Profile management

### Manual Testing
- [ ] Dark/Light mode
- [ ] Animations
- [ ] API calls
- [ ] Error handling
- [ ] Payment flow
- [ ] Push notifications

---

## Monitoring & Maintenance

### Performance Monitoring
- [ ] App load time
- [ ] Screen render time
- [ ] API response time
- [ ] Memory usage

### Crash Reporting
- [ ] Firebase Crashlytics
- [ ] Sentry integration
- [ ] Error logs

### Analytics
- [ ] User engagement
- [ ] Feature usage
- [ ] Conversion rates
- [ ] Retention metrics

---

## Support & Resources

- **Documentation**: https://docs.luminaai.com
- **API Reference**: https://api-docs.luminaai.com
- **Support Email**: support@luminaai.com
- **Developer Portal**: https://developer.luminaai.com

---

**Last Updated**: February 9, 2026
**Version**: 1.0.0
