# Lumina AI - Features Documentation

## 🎯 Application Overview

**Lumina AI** is a comprehensive AI-powered marketing assistant mobile application designed for iOS and Android platforms. The app helps businesses and entrepreneurs develop effective marketing strategies through intelligent conversations and personalized recommendations.

---

## 📱 Mobile App Features (Current POC)

### 1. Authentication & Onboarding

#### 1.1 Splash Screen
- **Beautiful Gradient Animation**: Smooth color transitions from purple to pink to beige
- **App Logo Animation**: Scale and shimmer effects on the AI icon
- **Typewriter Text Effect**: Animated app name reveal
- **Loading Indicator**: Subtle loading animation
- **Auto-navigation**: Automatically redirects to login after 4 seconds

**Implementation Details:**
- Uses `flutter_animate` for smooth animations
- Uses `animated_text_kit` for typewriter effect
- Gradient background adapts to theme (dark/light)

#### 1.2 Login Screen
- **Email/Password Login**: Traditional authentication method
- **Google Sign-In**: OAuth integration (ready for backend)
- **Apple Sign-In**: OAuth integration for iOS (ready for backend)
- **Form Validation**: Real-time input validation
- **Password Visibility Toggle**: Show/hide password feature
- **Forgot Password**: Password reset functionality (UI ready)
- **Smooth Animations**: Staggered entrance animations for form elements

**Validation Rules:**
- Email must contain @
- Password minimum 6 characters
- Required field validation

#### 1.3 Registration Screen
- **Email Registration**: New user sign-up
- **Mobile Number**: Phone number input
- **Password Confirmation**: Double password entry
- **Social Sign-Up**: Google and Apple registration options
- **Form Validation**: Comprehensive input validation
- **Terms Acceptance**: (Ready for implementation)

**Features:**
- Password strength indicator (ready for implementation)
- Real-time validation feedback
- Smooth keyboard handling

### 2. Main Application (Home Navigation)

#### 2.1 Bottom Navigation
- **Three Main Sections**:
  - Chat (AI Assistant)
  - Subscription (Plans & Billing)
  - Profile (User Settings)
- **Selected State Indicators**: Visual feedback for active tab
- **Smooth Transitions**: Fade animations between screens
- **Icon Animation**: Filled/outlined icon toggle

### 3. Chat Interface (Core Feature)

#### 3.1 Welcome Screen
- **Gradient Header**: Personalized greeting with app name
- **Credits Display**: Shows remaining AI credits (e.g., "245 Credits Remaining")
- **Upgrade Button**: Quick access to subscription plans
- **Theme Toggle**: Dark/Light mode switcher with animation
- **Suggestion Cards**: Quick-action prompts
  - "How to boost engagement for my business?"
  - "Creative ways to grow my brand"
  - "Ideas to promote my project without ads"

**UI Features:**
- Large, readable typography
- Gradient text effects
- Card-based suggestion layout
- Tap to auto-fill suggestions

#### 3.2 Chat Conversation
- **Message Bubbles**:
  - User messages: Purple background, right-aligned
  - AI messages: Dark/Light surface color, left-aligned
- **Avatars**:
  - User: Circular purple avatar with person icon
  - AI: Gradient circular avatar with sparkle icon
- **Timestamps**: Each message shows time
- **Smooth Scrolling**: Auto-scroll to latest message
- **Message Animation**: Fade-in and slide animations

#### 3.3 Input Area
- **Text Input**: Multi-line expandable text field
- **Attachment Button**: File upload functionality (icon)
- **Send Button**: Gradient circular button with send icon
- **Placeholder**: "Describe your project..."
- **Keyboard Management**: Proper keyboard avoidance

**Interaction:**
- Enter to send message
- Tap send button
- Attachment for file uploads (ready for implementation)

### 4. Subscription Management

#### 4.1 Active Subscription Card
- **Status Badge**: "Active" indicator with green background
- **Plan Name**: Currently active plan (e.g., "Free Plan")
- **Credits Remaining**: Real-time credit balance
- **Renewal Date**: Next billing date
- **Gradient Design**: Eye-catching card with border

#### 4.2 Available Plans

##### Free Plan
- **Price**: $0
- **Period**: Forever
- **Features**:
  - 245 credits per month
  - Basic AI features
  - Email support
- **Badge**: None

##### Pro Plan (Most Popular)
- **Price**: $19.99
- **Period**: per month
- **Features**:
  - 1,000 credits per month
  - Advanced AI features
  - Priority support
  - API access
- **Badge**: "MOST POPULAR" gradient badge

##### Premium Plan
- **Price**: $49.99
- **Period**: per month
- **Features**:
  - Unlimited credits
  - All AI features
  - 24/7 support
  - API access
  - Custom integrations
- **Badge**: None

**Plan Card Features:**
- Selectable cards with visual feedback
- Checkmark indicator on selected plan
- Feature list with checkmark icons
- Gradient styling for popular plan

#### 4.3 Coupon Code
- **Input Field**: Enter coupon code
- **Apply Button**: Validate and apply coupon
- **Success/Error Messages**: User feedback
- **Discount Display**: Shows applied discount (ready for implementation)

#### 4.4 Subscribe Button
- **Conditional Display**: Only shows when plan selected
- **Loading State**: Processing indicator
- **Success Animation**: Confirmation feedback
- **Error Handling**: User-friendly error messages

### 5. Profile Management

#### 5.1 Profile Header
- **Avatar**: Circular profile picture with gradient background
- **User Name**: Display name (e.g., "Jane Doe")
- **Email**: User email address
- **Gradient Card**: Beautiful header card with shadow

#### 5.2 Statistics Cards
- **Conversations**: Total chat count
- **Credits Used**: Cumulative credit usage
- **Icon Indicators**: Visual representation
- **Grid Layout**: Two-column responsive design

#### 5.3 Account Section
- **Purchase History**: View past transactions
- **Usage History**: Track AI usage over time
- **Clear History**: Delete conversation history
  - Confirmation dialog
  - Data deletion warning

#### 5.4 Preferences Section
- **Dark Mode Toggle**: 
  - Switch with smooth animation
  - Immediate theme update
  - Persistent across sessions
  - System default support (ready)
- **Notifications**: Enable/disable push notifications

#### 5.5 Information Section
- **About Us**: App information page
- **Terms & Conditions**: Legal documents (ready for content)
- **Privacy Policy**: Privacy information (ready for content)

#### 5.6 Account Actions
- **Logout**: Sign out functionality
  - Confirmation dialog
  - Session cleanup
  - Redirect to login

### 6. About Screen

#### 6.1 App Information
- **Logo Display**: Large animated app icon
- **App Name & Tagline**: Branding elements
- **Description**: Detailed app overview
- **Version Number**: Current app version

#### 6.2 Features List
- **AI-Powered Chat**: Description and icon
- **File Upload**: Feature overview
- **Flexible Plans**: Subscription info
- **Usage Analytics**: Tracking capabilities

#### 6.3 Contact Information
- **Email**: support@luminaai.com
- **Website**: www.luminaai.com
- **Phone**: +1 (555) 123-4567
- **Gradient Card**: Styled contact section

#### 6.4 Footer
- **Copyright**: © 2026 Lumina AI
- **Legal Links**: Terms, Privacy, etc.

---

## 🎨 Design Features

### Color System
- **Dark Mode Primary**: Purple (#B8A5D4) → Pink (#F5C4C4) → Beige (#F5E6C4)
- **Dark Mode Backgrounds**: #0A0A0A, #1A1A1A, #252525
- **Light Mode Primary**: Light Purple → Light Pink → Light Beige
- **Light Mode Backgrounds**: #FAFAFA, #FFFFFF, #F5F5F5
- **Accent Color**: #8B7FD8
- **Success**: #4CAF50
- **Error**: #EF5350

### Typography
- **System Font**: Default system font (San Francisco/Roboto)
- **Font Weights**: Regular (400), Medium (500), SemiBold (600), Bold (700)
- **Responsive Sizing**: Scales based on device

### Animations
- **Page Transitions**: Fade animations (300ms)
- **Element Entrance**: Staggered fade + slide (100-200ms delays)
- **Scale Effects**: Elastic curves for interactive elements
- **Shimmer Effects**: Loading and highlight animations
- **Gradient Animations**: Smooth color transitions

### Layout
- **Spacing System**: 8px base unit (8, 16, 24, 32)
- **Border Radius**: 12px, 16px, 20px for different elements
- **Shadows**: Subtle elevation with blur and offset
- **Responsive**: Adapts to all screen sizes

---

## 🔧 Technical Features

### State Management
- **BLoC Pattern**: Reactive state management
- **Theme BLoC**: Global theme state
- **Event-Driven**: User actions trigger events
- **State Persistence**: SharedPreferences for settings

### Data Persistence
- **SharedPreferences**: User preferences, theme settings
- **Secure Storage**: Ready for tokens and sensitive data
- **Local Cache**: Ready for offline support

### Navigation
- **Named Routes**: Clean navigation structure
- **Route Guards**: Ready for authentication checks
- **Deep Linking**: Ready for implementation
- **Back Navigation**: Proper stack management

### Performance
- **Lazy Loading**: Screens loaded on demand
- **Const Constructors**: Minimize rebuilds
- **Widget Optimization**: Efficient render tree
- **Image Optimization**: Ready for caching

### Error Handling
- **Form Validation**: Real-time user feedback
- **Network Errors**: Ready for API error handling
- **User-Friendly Messages**: Clear error communication
- **Retry Mechanisms**: Ready for implementation

---

## 🚀 Ready for Integration

### Authentication Services
- Google OAuth configuration ready
- Apple Sign-In configuration ready
- JWT token management structure ready
- Secure storage for credentials ready

### API Integration
- Dio HTTP client configured
- API endpoint structure defined
- Request/Response models ready
- Error handling framework ready

### Payment Integration
- Stripe SDK integrated
- In-app purchase SDK integrated
- Payment flow UI complete
- Subscription management ready

### Analytics
- Event tracking structure ready
- Screen view tracking ready
- User behavior tracking ready
- Conversion tracking ready

---

## 📊 Usage Scenarios

### Scenario 1: New User Onboarding
1. User opens app → Splash screen animation
2. Redirects to login screen
3. User taps "Continue with Google"
4. OAuth flow (ready for backend)
5. Lands on Chat screen with welcome message

### Scenario 2: Regular Usage
1. User opens app (already logged in)
2. Sees chat history or welcome screen
3. Types question or selects suggestion
4. Receives AI response
5. Credits deducted automatically

### Scenario 3: Subscription Upgrade
1. User taps "Upgrade" button
2. Navigates to Subscription screen
3. Reviews available plans
4. Selects Pro plan
5. Taps Subscribe button
6. Payment flow (ready for implementation)
7. Plan activated immediately

### Scenario 4: Theme Switching
1. User navigates to Profile
2. Taps Dark Mode toggle
3. Theme switches with animation
4. Preference saved locally
5. Persists across app restarts

---

## 📱 Platform-Specific Features

### iOS
- SF Symbols compatibility
- Safe area handling
- Native animations
- Haptic feedback ready
- App Store integration ready
- Apple Sign-In fully configured

### Android
- Material Design 3
- Edge-to-edge display
- Android animations
- Google Play integration ready
- Google Sign-In fully configured

---

## 🔐 Security Features (Ready)

- **Secure Storage**: For tokens and sensitive data
- **SSL Pinning**: Ready for API calls
- **Encrypted Storage**: For user data
- **Biometric Auth**: Ready for implementation
- **Session Management**: Automatic expiry ready

---

## 📈 Analytics Events (Ready to Implement)

### User Events
- `user_signup`: New user registration
- `user_login`: Successful login
- `user_logout`: User signs out

### Chat Events
- `message_sent`: User sends message
- `ai_response_received`: AI responds
- `suggestion_tapped`: Quick action used
- `credits_used`: Credit deduction

### Subscription Events
- `plan_viewed`: User views subscription
- `plan_selected`: User selects plan
- `subscription_started`: Successful purchase
- `subscription_cancelled`: Cancellation

### Engagement Events
- `screen_view`: Screen transitions
- `theme_changed`: Dark/Light mode toggle
- `profile_updated`: User updates info

---

## 🎯 Key Performance Indicators (KPIs)

### User Acquisition
- Daily Active Users (DAU)
- Monthly Active Users (MAU)
- User retention rate
- Conversion rate (free to paid)

### Engagement
- Average session duration
- Messages per session
- Feature usage rate
- Return user rate

### Revenue
- Subscription conversion rate
- Average Revenue Per User (ARPU)
- Churn rate
- Customer Lifetime Value (CLV)

---

## 🔄 Future Enhancements (Roadmap)

### Phase 2
- [ ] Real AI integration
- [ ] Backend API connectivity
- [ ] Push notifications
- [ ] Payment processing

### Phase 3
- [ ] Voice input/output
- [ ] Image generation
- [ ] Multi-language support
- [ ] Offline mode

### Phase 4
- [ ] Team collaboration
- [ ] Advanced analytics
- [ ] Custom AI models
- [ ] White-label solution

---

**Document Version**: 1.0.0  
**Last Updated**: February 9, 2026  
**Status**: POC Complete, Ready for Backend Integration
