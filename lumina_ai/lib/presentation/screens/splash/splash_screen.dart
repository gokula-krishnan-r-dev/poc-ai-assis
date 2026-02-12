import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../routes/app_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat(reverse: true);

    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed(AppRouter.login);
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.loginScreenGradient,
        ),
        child: Stack(
          children: [
            // Main content
            SafeArea(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // App name with typewriter
                    _buildAppName(),
                    const SizedBox(height: 12),
                    // Tagline
                    _buildTagline(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildBackgroundOrbs() {
    return [
      Positioned(
        top: MediaQuery.of(context).size.height * 0.12,
        left: MediaQuery.of(context).size.width * 0.1,
        child: AnimatedBuilder(
          animation: _glowController,
          builder: (context, child) {
            return Container(
              width: 80 + (_glowController.value * 40),
              height: 80 + (_glowController.value * 40),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.loginAccent.withOpacity(0.06),
              ),
            );
          },
        ),
      ),
      Positioned(
        bottom: MediaQuery.of(context).size.height * 0.2,
        right: MediaQuery.of(context).size.width * 0.08,
        child: AnimatedBuilder(
          animation: _glowController,
          builder: (context, child) {
            final v = 1 - _glowController.value;
            return Container(
              width: 60 + (v * 30),
              height: 60 + (v * 30),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.loginAccent.withOpacity(0.05),
              ),
            );
          },
        ),
      ),
    ];
  }

  Widget _buildLogo() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        final scale = 1.0 + (_pulseController.value * 0.04);
        return Transform.scale(
          scale: scale,
          child: child,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.loginSurface.withOpacity(0.6),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.loginAccent.withOpacity(0.25),
              blurRadius: 24,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.auto_awesome,
              size: 44,
              color: Colors.white,
            ),
            const SizedBox(width: 12),
            Text(
              'Lumina ',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.loginAccent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'AI',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .scale(
          duration: const Duration(milliseconds: 700),
          curve: Curves.elasticOut,
        )
        .fadeIn(duration: const Duration(milliseconds: 400))
        .then()
        .shimmer(
          duration: const Duration(milliseconds: 1200),
          color: AppColors.loginAccent.withOpacity(0.3),
        );
  }

  Widget _buildAppName() {
    return SizedBox(
      height: 56,
      child: AnimatedTextKit(
        animatedTexts: [
          TypewriterAnimatedText(
            AppStrings.appName,
            textStyle: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
            speed: const Duration(milliseconds: 120),
          ),
        ],
        totalRepeatCount: 1,
      ),
    )
        .animate()
        .fadeIn(
          delay: const Duration(milliseconds: 500),
          duration: const Duration(milliseconds: 400),
        )
        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic);
  }

  Widget _buildTagline() {
    return Text(
      AppStrings.appTagline,
      style: TextStyle(
        fontSize: 15,
        color: AppColors.loginBodyText,
        letterSpacing: 0.3,
      ),
      textAlign: TextAlign.center,
    )
        .animate()
        .fadeIn(
          delay: const Duration(milliseconds: 1600),
          duration: const Duration(milliseconds: 600),
        )
        .slideY(begin: 0.15, end: 0, curve: Curves.easeOutCubic);
  }

  Widget _buildLoadingIndicator() {
    return SizedBox(
      width: 44,
      height: 44,
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(
          AppColors.loginAccent,
        ),
        strokeWidth: 3,
        strokeCap: StrokeCap.round,
      ),
    )
        .animate()
        .fadeIn(
          delay: const Duration(milliseconds: 2000),
          duration: const Duration(milliseconds: 500),
        )
        .scale(
          begin: const Offset(0.5, 0.5),
          end: const Offset(1, 1),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutBack,
        );
  }
}
