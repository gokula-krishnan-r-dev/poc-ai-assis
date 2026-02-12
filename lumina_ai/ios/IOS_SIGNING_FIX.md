# Fix iOS code signing (Apple ID rejected + no provisioning profile)

## "Module 'file_picker' not found" when Archiving

If you see this in `GeneratedPluginRegistrant.m` when building from Xcode (Product → Archive):

1. **One-time fix:** In `ios/Runner/GeneratedPluginRegistrant.m`, replace the file_picker block:
   - **From:** the `#if __has_include(...) #import ... #else @import file_picker; #endif` block  
   - **To:** a single line: `#import <file_picker/FilePickerPlugin.h>`
2. **Clean and reinstall pods:** From project root run:
   ```bash
   flutter clean && flutter pub get && cd ios && rm -rf Pods Podfile.lock && pod install && cd ..
   ```
   Then re-apply step 1 if `GeneratedPluginRegistrant.m` was regenerated (it often is by `flutter pub get`).
3. **Prefer building the archive via Flutter:** `flutter build ipa` (or `flutter build ios --no-codesign` to test) so the correct Pods and paths are used.

---

## Option A: Run on iOS Simulator (no signing needed)

Use this while you fix your Apple ID. Simulator does **not** require an Apple ID or provisioning profile.

```bash
cd /Users/gokul/Documents/personal/AI-Assistant/lumina_ai
flutter run
# When prompted, choose an iOS Simulator (e.g. iPhone 16)
# Or explicitly: flutter run -d "iPhone 16"
```

---

## Option B: Fix signing and run on a real device

### Step 1: Fix Apple ID login

Your account `gokulakrishnanr812@gmail.com` was **rejected** (wrong password, 2FA, or session expired).

1. **Sign out and back in (Xcode)**  
   - Open **Xcode** → **Settings** (or **Xcode** → **Preferences** on older Xcode) → **Accounts**.  
   - Select the account `gokulakrishnanr812@gmail.com` → **-** to remove it.  
   - Click **+** → **Apple ID** and sign in again with the correct password and 2FA.

2. **Check macOS Apple ID**  
   - **System Settings** → **[Your name]** (Apple ID).  
   - Ensure you’re signed in and there are no warnings (e.g. “Sign in again”).

3. **If you use 2FA**  
   - Use an **app-specific password** if Xcode keeps asking for a password:  
     [appleid.apple.com](https://appleid.apple.com) → Sign-In and Security → App-Specific Passwords → Generate, then use that in Xcode when prompted.

### Step 2: Open the project in Xcode and set signing

1. Open the **iOS workspace** (not the `.xcodeproj`):

   ```bash
   open /Users/gokul/Documents/personal/AI-Assistant/lumina_ai/ios/Runner.xcworkspace
   ```

2. In Xcode:
   - Select the **Runner** project in the left sidebar.
   - Select the **Runner** target.
   - Open **Signing & Capabilities**.
   - Check **Automatically manage signing**.
   - Set **Team** to your Apple ID team (e.g. “Your Name (Personal Team)”).  
     If you don’t see a team, go back to **Xcode → Settings → Accounts** and ensure the account is added and has a team.

3. If you see “Failed to register bundle identifier” or “No profiles for com.lumina.luminaAi”:
   - Your **free** Apple ID can only have one app per bundle ID.
   - Change the bundle ID to something unique, e.g. `com.lumina.luminaAi.dev` or `com.yourname.luminaAi` (see below).

### Step 3: (Optional) Use a unique bundle ID

If the bundle ID `com.lumina.luminaAi` is already in use (by you or someone else), change it in Xcode:

- **Signing & Capabilities** → under **Bundle Identifier** change:
  - from: `com.lumina.luminaAi`
  - to: e.g. `com.lumina.luminaAi.dev` or `com.yourname.luminaAi`

Then build again from Xcode (**Product → Build**) or from terminal:

```bash
cd /Users/gokul/Documents/personal/AI-Assistant/lumina_ai
flutter run
# Choose your connected iPhone when prompted
```

---

## Quick checklist

- [ ] Apple ID re-added in Xcode (Settings → Accounts) and no “rejected” error  
- [ ] Runner.xcworkspace opened in Xcode  
- [ ] Runner target → Signing & Capabilities → **Automatically manage signing** ON  
- [ ] **Team** set to your Apple ID team  
- [ ] If needed, bundle ID changed to a unique value  
- [ ] **Product → Build** in Xcode succeeds  
- [ ] `flutter run` and pick your iPhone

If you only need to run the app for development, **Option A (simulator)** is enough until you fix the Apple ID and signing.

---

## Why `flutter build ipa` fails (No "iOS Distribution" certificate)

Errors you saw:

- **No signing certificate "iOS Distribution" found**
- **Team "Gokula Krishnan R" does not have permission to create "iOS App Store" provisioning profiles**

That means your Apple ID is a **free** account (Personal Team). Free accounts can run the app on your device with `flutter run`, but they **cannot**:

- Create an **iOS Distribution** certificate  
- Create **App Store** or **TestFlight** provisioning profiles  
- Export an **.ipa** for App Store or TestFlight  

So `flutter build ipa` will always fail at the **export** step with a free account.

---

## Option C: Get a working .ipa (choose one)

### C1. You have (or will get) a **paid** Apple Developer account ($99/year)

1. **Enroll**: [developer.apple.com/programs/enroll](https://developer.apple.com/programs/enroll)  
   After approval, your team gets permission to create Distribution certificates and App Store profiles.

2. **Create the Distribution certificate (once per Mac)**  
   - Open **Xcode** → **Settings** → **Accounts** → select your Apple ID → **Manage Certificates**.  
   - Click **+** → **Apple Distribution**.  
   - Xcode will create and install the "iOS Distribution" certificate.

3. **Export the IPA from your existing archive**  
   - Open the archive Flutter already built:
     ```bash
     open /Users/gokul/Documents/personal/AI-Assistant/lumina_ai/build/ios/archive/Runner.xcarchive
     ```
   - In Xcode: **Window** → **Organizer** (or **Product** → **Archive** if you need a new archive).  
   - Select the **Runner** archive → **Distribute App**.  
   - Choose **App Store Connect** (for TestFlight/App Store) or **Ad Hoc** (for registered devices only).  
   - Follow the wizard; use **Automatically manage signing** if offered.  
   - When done, you get an **.ipa** file.

4. **Or build and export from the command line again**  
   After the Distribution certificate and App Store profile exist:
   ```bash
   cd /Users/gokul/Documents/personal/AI-Assistant/lumina_ai
   flutter build ipa
   ```
   The .ipa will be in `build/ios/ipa/`.

### C2. You want to stay on a **free** account

You **cannot** get an App Store or TestFlight .ipa with a free account. You can:

- **Run on your device (recommended):**
  ```bash
  cd /Users/gokul/Documents/personal/AI-Assistant/lumina_ai
  flutter run
  ```
  Select your connected iPhone when prompted.

- **Run on the iOS Simulator:**  
  Same command; when asked, choose an iPhone simulator.

To distribute to TestFlight or the App Store, you must enroll in the [Apple Developer Program](https://developer.apple.com/programs/enroll) ($99/year).
