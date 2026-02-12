import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../routes/app_router.dart';
import '../../widgets/chat_message_bubble.dart';

/// English locale for speech recognition so transcribed text is in English.
const String _kSpeechLocaleEn = 'en_US';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = [];
  final ScrollController _scrollController = ScrollController();
  final SpeechToText _speech = SpeechToText();

  bool _speechAvailable = false;
  bool _isListening = false;
  bool _speechInitialized = false;

  static const List<String> _suggestionChips = [
    AppStrings.suggestionError,
    AppStrings.suggestionContrast,
  ];

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  Future<void> _initSpeech() async {
    try {
      final available = await _speech.initialize(
        onStatus: _onSpeechStatus,
        onError: _onSpeechError,
      );
      if (!mounted) return;
      setState(() {
        _speechAvailable = available;
        _speechInitialized = true;
      });
    } on MissingPluginException catch (e) {
      if (kDebugMode) {
        debugPrint('SpeechToText not available on this platform: $e');
      }
      if (!mounted) return;
      setState(() {
        _speechAvailable = false;
        _speechInitialized = true;
      });
    } catch (e, st) {
      if (kDebugMode) {
        debugPrint('SpeechToText init failed: $e\n$st');
      }
      if (!mounted) return;
      setState(() {
        _speechAvailable = false;
        _speechInitialized = true;
      });
    }
  }

  void _onSpeechStatus(String status) {
    if (!mounted) return;
    setState(() => _isListening = _speech.isListening);
  }

  void _onSpeechError(Object error) {
    if (!mounted) return;
    setState(() => _isListening = false);
  }

  Future<bool> _requestMicPermission() async {
    final status = await Permission.microphone.request();
    if (status.isGranted) return true;
    if (status.isPermanentlyDenied && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(AppStrings.micPermissionPermanent),
          action: SnackBarAction(
            label: 'Settings',
            onPressed: () => openAppSettings(),
          ),
        ),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.micPermissionDenied)),
      );
    }
    return false;
  }

  Future<void> _toggleListening() async {
    if (!_speechInitialized || !_speechAvailable) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.speechNotAvailable)),
        );
      }
      return;
    }
    try {
      if (_isListening) {
        await _speech.stop();
        if (mounted) setState(() => _isListening = false);
        return;
      }
      final allowed = await _requestMicPermission();
      if (!allowed || !mounted) return;

      final locales = await _speech.locales();
      final hasEnLocale = locales.any(
        (l) => l.localeId == _kSpeechLocaleEn || l.localeId.startsWith('en_'),
      );
      final localeId = hasEnLocale ? _kSpeechLocaleEn : null;

      await _speech.listen(
        onResult: _onSpeechResult,
        localeId: localeId,
        listenFor: const Duration(seconds: 60),
        pauseFor: const Duration(seconds: 5),
        listenOptions: SpeechListenOptions(partialResults: true),
      );
      if (mounted) setState(() => _isListening = _speech.isListening);
    } catch (e) {
      if (kDebugMode) debugPrint('Speech listen/stop error: $e');
      if (mounted) {
        setState(() => _isListening = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.speechNotAvailable)),
        );
      }
    }
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    if (!mounted) return;
    final text = result.recognizedWords.trim();
    if (text.isEmpty) return;
    final controller = _messageController;
    final current = controller.text.trim();
    final newText = current.isEmpty ? text : '$current $text';
    controller.text = newText;
    controller.selection = TextSelection.collapsed(offset: newText.length);
  }

  @override
  void dispose() {
    if (_speechAvailable) {
      try {
        _speech.stop();
      } catch (_) {}
    }
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessage(
          text: text,
          isUser: true,
          timestamp: DateTime.now(),
        ),
      );
      _messageController.clear();

      Future.delayed(const Duration(milliseconds: 500), () {
        if (!mounted) return;
        setState(() {
          _messages.add(
            ChatMessage(
              text:
                  'Here are a few things to try:\n\n1. Disable unnecessary extensions\n2. Clear cache and cookies\n3. Check your internet connection\n\nYour laptop might be running low on space — consider freeing some up.',
              isUser: false,
              timestamp: DateTime.now(),
            ),
          );
          _scrollToBottom();
        });
      });
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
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
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: _messages.isEmpty
                    ? _buildWelcomeScreen(context)
                    : _buildMessagesList(),
              ),
              _buildInputSection(context),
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
            onPressed: () {},
            icon: const Icon(Icons.menu_book_rounded),
            color: AppColors.loginBodyText,
          ),
          const Spacer(),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRouter.subscription),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.loginAccent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  AppStrings.upgrade,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.loginBackground,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () =>
                  Navigator.of(context).pushNamed(AppRouter.profile),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.loginSurface,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.person_rounded,
                  size: 22,
                  color: AppColors.loginBodyText,
                ),
              ),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 200.ms)
        .slideY(begin: -0.05, end: 0, curve: Curves.easeOut);
  }

  Widget _buildWelcomeScreen(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 48),
          Text(
            AppStrings.whatCanIHelpWith,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.25,
            ),
          )
              .animate()
              .fadeIn(delay: 150.ms)
              .slideY(begin: 0.08, end: 0, curve: Curves.easeOut),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildMessagesList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        final isLastAi = !message.isUser &&
            (index == _messages.length - 1 ||
                (index < _messages.length - 1 && _messages[index + 1].isUser));
        return ChatMessageBubble(
          message: message,
          useMinimalStyle: false,
          showFeedbackIcons: isLastAi,
        )
            .animate()
            .fadeIn(duration: 260.ms)
            .slideY(begin: 0.06, end: 0, curve: Curves.easeOut);
      },
    );
  }

  Widget _buildInputSection(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildBottomSuggestionChips(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.loginSurface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.borderColor, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildVoiceButton(),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                        hintText: _isListening
                            ? AppStrings.listening
                            : AppStrings.askAnything,
                        hintStyle: const TextStyle(
                          color: AppColors.loginHint,
                          fontSize: 15,
                        ),
                        border: InputBorder.none,
                        filled: false,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                        isDense: true,
                      ),
                      maxLines: null,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 6),
                  _buildSendButton(),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Text(
              AppStrings.aiDisclaimer,
              style: TextStyle(
                fontSize: 10,
                color: AppColors.loginBodyText.withValues(alpha: 0.9),
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 200.ms)
        .slideY(begin: 0.06, end: 0, curve: Curves.easeOut);
  }

  Widget _buildVoiceButton() {
    final isActive = _isListening;
    final bgColor = isActive
        ? AppColors.error.withValues(alpha: 0.25)
        : AppColors.loginBodyText.withValues(alpha: 0.2);
    final fgColor = isActive ? AppColors.error : AppColors.loginBodyText;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _speechInitialized ? _toggleListening : null,
        borderRadius: BorderRadius.circular(20),
        child: Tooltip(
          message: _isListening
              ? AppStrings.listening
              : AppStrings.tapToSpeak,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isActive ? Icons.mic_rounded : Icons.mic_none_rounded,
              size: 22,
              color: fgColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSuggestionChips() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
      child: Row(
        children: List.generate(_suggestionChips.length, (i) {
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: i == 0 ? 0 : 8, right: i == _suggestionChips.length - 1 ? 0 : 8),
              child: _SuggestionChip(
                label: _suggestionChips[i],
                onTap: () => _messageController.text = _suggestionChips[i],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSendButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _sendMessage,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.loginAccent,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: AppColors.loginAccent.withValues(alpha: 0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Icon(
            Icons.arrow_upward_rounded,
            color: AppColors.loginBackground,
            size: 24,
          ),
        ),
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.loginSurface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.borderColor, width: 1),
          ),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.loginBodyText,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}
