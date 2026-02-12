import 'package:flutter/material.dart';

class AppColors {
  // Dark Mode Colors - Primary Gradient
  static const Color darkPrimaryStart = Color(0xFFB8A5D4); // Light Purple
  static const Color darkPrimaryMid = Color(0xFFF5C4C4); // Soft Pink
  static const Color darkPrimaryEnd = Color(0xFFF5E6C4); // Warm Beige
  
  // Light Mode Colors
  static const Color lightPrimaryStart = Color(0xFFE8DFF5);
  static const Color lightPrimaryMid = Color(0xFFFCE1E4);
  static const Color lightPrimaryEnd = Color(0xFFFFF4E6);
  
  // Dark Mode Background
  static const Color darkBackground = Color(0xFF0A0A0A);
  static const Color darkSurface = Color(0xFF1A1A1A);
  static const Color darkCard = Color(0xFF252525);
  
  // Light Mode Background
  static const Color lightBackground = Color(0xFFFAFAFA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFF5F5F5);
  
  // Text Colors
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB0B0B0);
  static const Color lightTextPrimary = Color(0xFF1A1A1A);
  static const Color lightTextSecondary = Color(0xFF6B6B6B);
  
  // Accent Colors
  static const Color accent = Color(0xFF8B7FD8);
  static const Color accentLight = Color(0xFFA89FE8);
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFEF5350);
  static const Color warning = Color(0xFFFFA726);
  static const Color info = Color(0xFF29B6F6);

  // Login / Get Started (Uber Eats–style)
  static const Color loginAccent = Color(0xFF99E600); // Lime green
  static const Color loginSurface = Color(0xFF2F2F2F); // Inputs, tabs, social buttons
  static const Color loginBackground = Color(0xFF000a02); // Screen background
  static const Color loginForgotPassword = Color(0xFFFF4500); // Red/orange link
  static const Color loginBodyText = Color(0xFFB0B0B0); // Grey body text
  static const Color loginHint = Color(0xFF808080); // Hint text

  // Login screen gradient (top subtle glow, fades into background — responsive to theme)
  static const Color loginGradientTop = Color(0xFF0f220c); // Dark green with subtle lime tint
  static const Color loginGradientMid = Color(0xFF081808); // Mid transition
  static const Color loginGradientBottom = Color(0xFF000a02); // Matches loginBackground

  /// Full-screen gradient for login/auth screens. Use as Container decoration.
  static const LinearGradient loginScreenGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.4, 1.0],
    colors: [
      loginGradientTop,
      loginGradientMid,
      loginGradientBottom,
    ],
  );
  
  // Chat Colors
  static const Color userMessageBg = Color(0xFF8B7FD8);
  static const Color aiMessageBg = Color(0xFF2A2A2A);

  // Chat minimal (light) - matches reference image; use with loginAccent for CTAs
  static const Color chatBg = Color(0xFFF5F5F7);
  static const Color chatInputBar = Color(0xFFEBEBEF);
  static const Color chatBubbleAi = Color(0xFFF5F5F7);
  static const Color chatBubbleUser = Color(0xFFE8E8EC);
  static const Color chatChipBg = Color(0xFFF0F0F4);
  static const Color chatTextPrimary = Color(0xFF1C1C1E);
  static const Color chatTextSecondary = Color(0xFF6B6B70);
  static const Color chatFieldBg = Color(0xFFFFFFFF);
  
  // Upgrade Button
  static const Color upgradeButton = Color(0xFF7FE8A5);
  static const Color upgradeButtonLight = Color(0xFF4CAF50);
  
  // Gradient
  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [darkPrimaryStart, darkPrimaryMid, darkPrimaryEnd],
  );
  
  static const LinearGradient lightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [lightPrimaryStart, lightPrimaryMid, lightPrimaryEnd],
  );


  //border colors
  static const Color borderColor = Color(0xFF333333);
}
