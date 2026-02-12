import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.loginScreenGradient,
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildLogo(context),
                      const SizedBox(height: 8),
                      Text(
                        AppStrings.appTagline,
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppColors.loginBodyText,
                          height: 1.4,
                        ),
                        textAlign: TextAlign.center,
                      )
                          .animate()
                          .fadeIn(delay: 400.ms)
                          .slideY(begin: 0.1, end: 0),
                      const SizedBox(height: 32),
                      _buildAboutCard(context),
                      const SizedBox(height: 20),
                      _buildContactCard(context),
                      const SizedBox(height: 28),
                      Text(
                        '© 2026 Lumina AI. All rights reserved.',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.loginBodyText.withValues(alpha: 0.8),
                        ),
                        textAlign: TextAlign.center,
                      ).animate().fadeIn(delay: 700.ms),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => Navigator.of(context).pop(),
            color: AppColors.loginBodyText,
          ),
          const Spacer(),
          const Text(
            AppStrings.aboutUs,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const Spacer(),
          const SizedBox(width: 48),
        ],
      ),
    ).animate().fadeIn(duration: 200.ms);
  }

  Widget _buildLogo(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Lumina ',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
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
    )
        .animate()
        .scale(duration: 500.ms, curve: Curves.easeOut)
        .shimmer(delay: 400.ms);
  }

  Widget _buildAboutCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.loginSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'About Lumina AI',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Lumina AI is your intelligent marketing assistant designed to help businesses and entrepreneurs grow their projects effectively. Using advanced AI technology, we provide personalized suggestions and strategies to boost your brand\'s presence.',
            style: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: AppColors.loginBodyText,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Features',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          _buildFeatureItem(
            context,
            icon: Icons.chat_bubble_outline_rounded,
            title: 'AI-Powered Chat',
            description: 'Get instant marketing advice and strategies',
          ),
          const SizedBox(height: 12),
          _buildFeatureItem(
            context,
            icon: Icons.upload_file_rounded,
            title: 'File Upload',
            description: 'Share your project details for better insights',
          ),
          const SizedBox(height: 12),
          _buildFeatureItem(
            context,
            icon: Icons.workspace_premium_rounded,
            title: 'Flexible Plans',
            description: 'Choose a plan that fits your needs',
          ),
          const SizedBox(height: 12),
          _buildFeatureItem(
            context,
            icon: Icons.analytics_rounded,
            title: 'Usage Analytics',
            description: 'Track your AI usage and history',
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 500.ms)
        .slideY(begin: 0.08, end: 0, curve: Curves.easeOut);
  }

  Widget _buildFeatureItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.loginAccent.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.loginAccent, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.loginBodyText,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.loginSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            AppStrings.contactUs,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          _buildContactItem(icon: Icons.email_outlined, text: 'support@luminaai.com'),
          const SizedBox(height: 14),
          _buildContactItem(icon: Icons.language_rounded, text: 'www.luminaai.com'),
          const SizedBox(height: 14),
          _buildContactItem(icon: Icons.phone_rounded, text: '+1 (555) 123-4567'),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 600.ms)
        .slideY(begin: 0.08, end: 0, curve: Curves.easeOut);
  }

  Widget _buildContactItem({required IconData icon, required String text}) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.loginAccent.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.loginAccent, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: AppColors.loginBodyText,
              fontSize: 15,
            ),
          ),
        ),
      ],
    );
  }
}
