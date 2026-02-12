# Assets Folder

## 📁 Structure

```
assets/
├── images/          # App images and graphics
├── animations/      # Lottie animations
└── icons/          # App icons and small graphics
```

## 🖼️ Images Folder

Place your image assets here:

### Logo
- `logo.png` - Main app logo (512x512 recommended)
- `logo_white.png` - White version for dark backgrounds
- `logo_colored.png` - Colored version

### Splash Screen
- `splash_bg.png` - Background image (optional)

### Onboarding
- `onboarding_1.png` - First onboarding screen
- `onboarding_2.png` - Second onboarding screen
- `onboarding_3.png` - Third onboarding screen

### Features
- `chat_preview.png` - Chat feature preview
- `subscription_preview.png` - Subscription preview

### Social
- `google_icon.png` - Google logo (48x48)
- `apple_icon.png` - Apple logo (48x48)

**Recommended Formats:**
- PNG with transparency
- JPEG for photos
- SVG for icons (with flutter_svg package)

**Recommended Sizes:**
- Icons: 48x48, 96x96 (@2x, @3x)
- Logo: 512x512
- Images: Width <= 1024px

## 🎬 Animations Folder

Place Lottie JSON animation files here:

### Splash
- `splash_animation.json` - Splash screen animation

### Loading
- `loading.json` - General loading animation
- `ai_thinking.json` - AI processing animation

### Success
- `success.json` - Success feedback animation
- `payment_success.json` - Payment success

### Empty States
- `empty_chat.json` - No conversations
- `no_subscription.json` - Free plan

**Where to find Lottie animations:**
- [LottieFiles](https://lottiefiles.com/)
- [IconScout](https://iconscout.com/lottie-animations)

## 🎨 Icons Folder

Small icons and graphics:

### UI Icons
- `mic_icon.png` - Microphone icon
- `upload_icon.png` - File upload icon
- `camera_icon.png` - Camera icon

### Feature Icons
- `ai_icon.png` - AI feature icon
- `chat_icon.png` - Chat icon
- `subscription_icon.png` - Subscription icon

**Recommended Sizes:**
- Small: 24x24
- Medium: 32x32
- Large: 48x48

## 📝 Usage in Code

### Images
```dart
Image.asset('assets/images/logo.png')
```

### Lottie Animations
```dart
Lottie.asset('assets/animations/loading.json')
```

### With CachedNetworkImage
```dart
CachedNetworkImage(
  imageUrl: url,
  placeholder: (context, url) => Image.asset('assets/images/placeholder.png'),
)
```

## 🎯 Tips

1. **Optimize Images:**
   - Use tools like [TinyPNG](https://tinypng.com/)
   - Compress without quality loss
   - Remove metadata

2. **Multiple Resolutions:**
   ```
   assets/images/
   ├── logo.png       (1x - mdpi)
   ├── 2.0x/
   │   └── logo.png   (2x - hdpi)
   └── 3.0x/
       └── logo.png   (3x - xhdpi)
   ```

3. **Naming Convention:**
   - Use lowercase
   - Use underscores: `my_image.png`
   - Be descriptive: `button_gradient_bg.png`

4. **File Sizes:**
   - Keep images < 500KB
   - Use WebP format for better compression
   - Compress Lottie files

## 🚀 Production Checklist

- [ ] All images optimized
- [ ] Multiple resolutions provided
- [ ] Animations tested on devices
- [ ] No unused assets
- [ ] Assets properly named
- [ ] Copyright/license checked

## 📚 Resources

- [Flutter Assets Guide](https://docs.flutter.dev/development/ui/assets-and-images)
- [LottieFiles](https://lottiefiles.com/)
- [TinyPNG](https://tinypng.com/)
- [Unsplash](https://unsplash.com/) - Free images
- [Pexels](https://www.pexels.com/) - Free images
