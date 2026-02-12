# Lumina AI - Quick Start Guide

## 🚀 Get Started in 5 Minutes

### Step 1: Verify Installation
```bash
flutter --version
```
Should show Flutter 3.9.2 or higher.

### Step 2: Navigate to Project
```bash
cd /Users/gokul/Documents/personal/AI-Assistant/lumina_ai
```

### Step 3: Get Dependencies (Already Done)
```bash
flutter pub get
```

### Step 4: Run the App

#### For iOS Simulator
```bash
flutter run -d ios
```

#### For Android Emulator
```bash
flutter run -d android
```

#### For Physical Device
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

### Step 5: Explore the App

1. **Splash Screen** (4 seconds)
   - Watch the beautiful animation
   
2. **Login Screen**
   - Try Google Sign-In button (UI only)
   - Try Apple Sign-In button (UI only)
   - Or enter any email and password (no real auth yet)
   - Tap Login
   
3. **Home Screen**
   - Navigate between tabs:
     - Chat (AI conversations)
     - Subscription (Plans)
     - Profile (Settings)
   
4. **Chat Screen**
   - Tap suggestion cards
   - Type a message
   - Tap send button
   - Toggle dark/light mode
   
5. **Subscription Screen**
   - View available plans
   - Select a plan
   - Try coupon code input
   
6. **Profile Screen**
   - Toggle dark mode
   - Navigate to About
   - Try logout

---

## 🎨 Try Dark Mode

1. Go to **Profile** tab
2. Toggle **Dark Mode** switch
3. Watch the smooth transition!
4. Theme persists across app restarts

---

## 📱 Test on Real Device

### iOS
```bash
# Connect iPhone via USB
# Trust computer on device
flutter run
```

### Android
```bash
# Enable Developer Options on Android
# Enable USB Debugging
# Connect via USB
flutter run
```

---

## 🔧 Troubleshooting

### Issue: "No devices found"
**Solution:**
```bash
# Check for simulators
open -a Simulator

# Or create Android emulator
flutter emulators --launch <emulator-id>
```

### Issue: "Command not found: flutter"
**Solution:**
```bash
# Add Flutter to PATH
export PATH="$PATH:/path/to/flutter/bin"
```

### Issue: Build errors
**Solution:**
```bash
# Clean build
flutter clean
flutter pub get
flutter run
```

### Issue: iOS Simulator not starting
**Solution:**
```bash
# Start Simulator manually
open -a Simulator

# Then run
flutter run
```

### Issue: Android Emulator not starting
**Solution:**
```bash
# List available emulators
flutter emulators

# Create new emulator if needed
flutter emulators --create

# Launch specific emulator
flutter emulators --launch <emulator-id>
```

---

## 📊 Performance Testing

### Enable Performance Overlay
```bash
flutter run --profile
```
Then press 'P' in terminal to toggle performance overlay.

### Check for Janky Frames
```bash
flutter run --trace-skia
```

### Memory Profiling
```bash
flutter run --profile
# Open DevTools
flutter pub global activate devtools
flutter pub global run devtools
```

---

## 🧪 Quick Tests

### Test 1: Theme Persistence
1. Toggle dark mode ON
2. Close app (swipe up)
3. Reopen app
4. Theme should still be dark ✅

### Test 2: Navigation
1. Navigate between all tabs
2. Go to About screen
3. Press back
4. Should return to Profile ✅

### Test 3: Chat Flow
1. Tap suggestion card
2. Message appears in input
3. Tap send
4. AI responds in chat ✅

### Test 4: Form Validation
1. Go to Login
2. Enter invalid email
3. See validation error ✅
4. Enter short password
5. See validation error ✅

---

## 🎯 Demo Flow (For Presentations)

### 1. Opening (30 seconds)
- Launch app
- Show splash animation
- "Beautiful gradient design with smooth animations"

### 2. Authentication (30 seconds)
- Show login screen
- Point out social login options
- Show form validation
- Quick login

### 3. Main Interface (1 minute)
- Navigate between tabs
- Show bottom navigation
- Highlight three main sections

### 4. Chat Feature (1 minute)
- Show welcome screen
- Click suggestion
- Send message
- Show AI response
- Highlight credits system

### 5. Subscription (45 seconds)
- Show current plan
- Scroll through plans
- Highlight "Most Popular"
- Show plan selection
- Enter coupon code

### 6. Profile & Settings (45 seconds)
- Show user profile
- Display statistics
- **Toggle dark mode** (key moment!)
- Show smooth transition
- Navigate to About

### 7. Theme Showcase (30 seconds)
- Toggle between light/dark
- Show how entire app transitions
- "Persistent across sessions"

### 8. Closing (15 seconds)
- "Production-ready POC"
- "Ready for backend integration"
- "Complete documentation included"

**Total Demo Time: ~5 minutes**

---

## 📸 Screenshots for Documentation

### Recommended Screenshots
1. Splash screen (mid-animation)
2. Login screen (light mode)
3. Chat welcome screen (dark mode)
4. Active chat conversation
5. Subscription plans
6. Profile screen
7. Dark mode toggle transition
8. About screen

### Taking Screenshots

#### iOS Simulator
- **Cmd + S** - Save screenshot
- Saved to Desktop

#### Android Emulator
- **Camera icon** in side panel
- Or use Android Studio

---

## 🔥 Hot Tips

### 1. Hot Reload
```
Press 'r' in terminal
or
Save file in IDE
```

### 2. Hot Restart
```
Press 'R' in terminal (capital R)
```

### 3. Clear Screen
```
Press 'c' in terminal
```

### 4. Quit
```
Press 'q' in terminal
```

### 5. Open DevTools
```
Press 'v' in terminal
```

---

## 🌟 Key Features to Highlight

1. ✨ **Smooth Animations**
   - Splash screen
   - Page transitions
   - Staggered entrance effects

2. 🎨 **Beautiful Design**
   - Gradient backgrounds
   - Modern Material Design 3
   - Professional color scheme

3. 🌓 **Theme System**
   - Dark/Light mode toggle
   - Persistent preference
   - Smooth transitions

4. 💬 **Chat Interface**
   - AI-style conversation
   - Message bubbles
   - Suggestion cards

5. 💳 **Subscription UI**
   - Multiple plans
   - Visual selection
   - Coupon system

6. 👤 **User Profile**
   - Statistics display
   - Settings management
   - Account actions

---

## 📝 Notes for Development

### Current State
- ✅ All UI complete and functional
- ✅ Navigation working perfectly
- ✅ Animations smooth
- ✅ Theme system operational
- ⏳ Backend integration pending
- ⏳ Real auth pending
- ⏳ Payment processing pending

### Mock Data
- User: "Jane Doe" / jane.doe@example.com
- Credits: 245 remaining
- Conversations: 124
- Credits Used: 3,245
- Plan: Free Plan

### Next Development Steps
1. Connect to backend API
2. Implement real authentication
3. Integrate AI service
4. Setup payment processing
5. Add push notifications

---

## 🎓 Learning Resources

### Flutter
- [Flutter Docs](https://docs.flutter.dev/)
- [Flutter YouTube](https://www.youtube.com/c/flutterdev)

### BLoC
- [BLoC Documentation](https://bloclibrary.dev/)
- [BLoC Tutorial](https://bloclibrary.dev/#/gettingstarted)

### Material Design
- [Material Design 3](https://m3.material.io/)
- [Flutter Material](https://docs.flutter.dev/development/ui/widgets/material)

---

## ⚡ Quick Commands Reference

```bash
# Run app
flutter run

# Build for iOS
flutter build ios

# Build for Android
flutter build apk

# Clean project
flutter clean

# Get dependencies
flutter pub get

# Run tests
flutter test

# Analyze code
flutter analyze

# Format code
flutter format .

# Check outdated packages
flutter pub outdated

# Upgrade packages
flutter pub upgrade
```

---

## 🎉 You're Ready!

The app is fully functional and ready to demonstrate. Enjoy exploring **Lumina AI**!

For detailed information:
- See [README.md](README.md) for comprehensive overview
- See [FEATURES.md](FEATURES.md) for feature documentation
- See [IMPLEMENTATION_GUIDE.md](IMPLEMENTATION_GUIDE.md) for backend integration
- See [PROJECT_STRUCTURE.md](PROJECT_STRUCTURE.md) for architecture details
- See [POC_SUMMARY.md](POC_SUMMARY.md) for project summary

---

**Happy Coding!** 🚀
