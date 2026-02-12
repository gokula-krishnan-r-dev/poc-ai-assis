import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../bloc/theme/theme_bloc.dart';
import '../../routes/app_router.dart';
import '../../widgets/profile_menu_item.dart';

const String _kPrefName = 'profile_name';
const String _kPrefEmail = 'profile_email';
const String _kPrefImagePath = 'profile_image_path';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker _picker = ImagePicker();
  String _displayName = 'Jane Doe';
  String _email = 'jane.doe@example.com';
  String? _imagePath;
  bool _loaded = false;

  static const String _conversationCount = '124';
  static const String _creditsUsed = '3,245';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _displayName = prefs.getString(_kPrefName) ?? _displayName;
      _email = prefs.getString(_kPrefEmail) ?? _email;
      _imagePath = prefs.getString(_kPrefImagePath);
      _loaded = true;
    });
  }

  Future<void> _saveProfile({String? name, String? email, String? imagePath}) async {
    final prefs = await SharedPreferences.getInstance();
    if (name != null) {
      await prefs.setString(_kPrefName, name);
      if (mounted) setState(() => _displayName = name);
    }
    if (email != null) {
      await prefs.setString(_kPrefEmail, email);
      if (mounted) setState(() => _email = email);
    }
    if (imagePath != null) {
      if (imagePath.isEmpty) {
        await prefs.remove(_kPrefImagePath);
        if (mounted) setState(() => _imagePath = null);
      } else {
        await prefs.setString(_kPrefImagePath, imagePath);
        if (mounted) setState(() => _imagePath = imagePath);
      }
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );
      if (file != null && mounted) {
        await _saveProfile(imagePath: file.path);
        if (mounted) Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppStrings.error}: $e')),
        );
      }
    }
  }

  void _showPhotoOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.loginSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                AppStrings.changePhoto,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              _photoOption(Icons.camera_alt_rounded, AppStrings.takePhoto, () => _pickImage(ImageSource.camera)),
              _photoOption(Icons.photo_library_rounded, AppStrings.chooseFromGallery, () => _pickImage(ImageSource.gallery)),
              if (_imagePath != null && _imagePath!.isNotEmpty)
                _photoOption(Icons.delete_outline_rounded, AppStrings.removePhoto, () async {
                  final navigator = Navigator.of(context);
                  await _saveProfile(imagePath: '');
                  if (mounted) navigator.pop();
                }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _photoOption(IconData icon, String label, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: AppColors.loginAccent, size: 24),
              const SizedBox(width: 16),
              Text(label, style: const TextStyle(color: AppColors.loginBodyText, fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditProfile() {
    final nameController = TextEditingController(text: _displayName);
    final emailController = TextEditingController(text: _email);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: AppColors.loginSurface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.editProfile,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: nameController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: AppStrings.fullName,
                labelStyle: const TextStyle(color: AppColors.loginHint),
                filled: true,
                fillColor: AppColors.loginBackground.withValues(alpha: 0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.borderColor),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: AppStrings.email,
                labelStyle: const TextStyle(color: AppColors.loginHint),
                filled: true,
                fillColor: AppColors.loginBackground.withValues(alpha: 0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.borderColor),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(AppStrings.cancel, style: TextStyle(color: AppColors.loginBodyText)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: FilledButton(
                    onPressed: () async {
                      final navigator = Navigator.of(context);
                      final messenger = ScaffoldMessenger.of(context);
                      final name = nameController.text.trim();
                      final email = emailController.text.trim();
                      if (name.isNotEmpty) await _saveProfile(name: name);
                      if (email.isNotEmpty) await _saveProfile(email: email);
                      if (mounted) {
                        navigator.pop();
                        messenger.showSnackBar(
                          const SnackBar(content: Text(AppStrings.profileUpdated)),
                        );
                      }
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.loginAccent,
                      foregroundColor: AppColors.loginBackground,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(AppStrings.save),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(gradient: AppColors.loginScreenGradient),
          child: const Center(
            child: CircularProgressIndicator(color: AppColors.loginAccent),
          ),
        ),
      );
    }

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.loginScreenGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                _buildLogo(),
                const SizedBox(height: 28),
                _buildProfileCard(),
                const SizedBox(height: 24),
                _buildStats(),
                const SizedBox(height: 28),
                _buildSectionTitle(AppStrings.account),
                const SizedBox(height: 12),
                _buildMenuItems(),
                const SizedBox(height: 28),
                _buildSectionTitle(AppStrings.information),
                const SizedBox(height: 12),
                _buildInformation(),
                const SizedBox(height: 28),
                _buildLogout(),
                const SizedBox(height: 16),
                _buildVersion(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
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
        .fadeIn(duration: 200.ms)
        .slideX(begin: -0.05, end: 0, curve: Curves.easeOut);
  }

  Widget _buildProfileCard() {
    final hasImage = _imagePath != null && _imagePath!.isNotEmpty;
    final fileExists = hasImage && (File(_imagePath!).existsSync());

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.loginSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: _showPhotoOptions,
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.loginAccent, width: 3),
                    color: AppColors.loginBodyText.withValues(alpha: 0.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: (hasImage && fileExists)
                      ? Image.file(File(_imagePath!), fit: BoxFit.cover)
                      : const Icon(Icons.person_rounded, size: 50, color: AppColors.loginBodyText),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.loginAccent,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.camera_alt_rounded, size: 18, color: AppColors.loginBackground),
                ),
              ],
            ),
          )
              .animate()
              .scale(duration: 400.ms, curve: Curves.easeOut),
          const SizedBox(height: 16),
          Text(
            _displayName,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          )
              .animate()
              .fadeIn(delay: 200.ms),
          const SizedBox(height: 4),
          Text(
            _email,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.loginBodyText,
            ),
            textAlign: TextAlign.center,
          )
              .animate()
              .fadeIn(delay: 300.ms),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _showEditProfile,
              icon: const Icon(Icons.edit_rounded, size: 20),
              label: const Text(AppStrings.editProfile),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.loginAccent,
                foregroundColor: AppColors.loginBackground,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          )
              .animate()
              .fadeIn(delay: 400.ms),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 150.ms)
        .slideY(begin: 0.06, end: 0, curve: Curves.easeOut);
  }

  Widget _buildStats() {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.chat_bubble_outline_rounded,
            title: AppStrings.conversationCount,
            value: _conversationCount,
          ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.1, end: 0),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.token_rounded,
            title: AppStrings.creditsUsed,
            value: _creditsUsed,
          ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.1, end: 0),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ).animate().fadeIn(duration: 200.ms);
  }

  Widget _buildMenuItems() {
    return Column(
      children: [
        ProfileMenuItem(
          icon: Icons.history_rounded,
          title: AppStrings.purchaseHistory,
          useLoginTheme: true,
          onTap: () {},
        ),
        const SizedBox(height: 12),
        ProfileMenuItem(
          icon: Icons.analytics_outlined,
          title: AppStrings.usageHistory,
          useLoginTheme: true,
          onTap: () {},
        ),
        const SizedBox(height: 12),
        ProfileMenuItem(
          icon: Icons.delete_outline_rounded,
          title: AppStrings.clearHistory,
          useLoginTheme: true,
          onTap: () => _showClearHistoryDialog(context),
        ),
      ],
    );
  }

  Widget _buildPreferences() {
    return Column(
      children: [
        BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) {
            return ProfileMenuItem(
              icon: state.isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
              title: AppStrings.darkMode,
              useLoginTheme: true,
              trailing: Switch(
                value: state.isDarkMode,
                onChanged: (value) {
                  context.read<ThemeBloc>().add(ThemeChanged(isDarkMode: value));
                },
                activeTrackColor: AppColors.loginAccent,
                activeThumbColor: AppColors.loginBackground,
              ),
              onTap: () {
                context.read<ThemeBloc>().add(ThemeChanged(isDarkMode: !state.isDarkMode));
              },
            );
          },
        ),
        const SizedBox(height: 12),
        ProfileMenuItem(
          icon: Icons.notifications_outlined,
          title: AppStrings.notifications,
          useLoginTheme: true,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildInformation() {
    return Column(
      children: [
        ProfileMenuItem(
          icon: Icons.info_outline_rounded,
          title: AppStrings.about,
          useLoginTheme: true,
          onTap: () => Navigator.of(context).pushNamed(AppRouter.about),
        ),
      ],
    );
  }

  Widget _buildLogout() {
    return ProfileMenuItem(
      icon: Icons.logout_rounded,
      title: AppStrings.logout,
      iconColor: AppColors.error,
      useLoginTheme: true,
      onTap: () => _showLogoutDialog(context),
    ).animate().fadeIn(duration: 200.ms);
  }

  Widget _buildVersion() {
    return Center(
      child: Text(
        '${AppStrings.version} 1.0.0',
        style: const TextStyle(
          fontSize: 12,
          color: AppColors.loginBodyText,
        ),
      ),
    );
  }

  void _showClearHistoryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.loginSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(AppStrings.clearHistory, style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to clear your conversation history?',
          style: TextStyle(color: AppColors.loginBodyText),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(AppStrings.cancel, style: TextStyle(color: AppColors.loginBodyText)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('History cleared')),
              );
            },
            child: const Text('Clear', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.loginSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(AppStrings.logout, style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to logout?',
          style: TextStyle(color: AppColors.loginBodyText),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(AppStrings.cancel, style: TextStyle(color: AppColors.loginBodyText)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamedAndRemoveUntil(AppRouter.login, (route) => false);
            },
            child: const Text(AppStrings.logout, style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.loginSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor, width: 1),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.loginAccent, size: 28),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.loginAccent,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.loginBodyText,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
