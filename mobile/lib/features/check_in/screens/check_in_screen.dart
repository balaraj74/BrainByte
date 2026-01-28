import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';
import '../../../core/router/app_router.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/chat_input.dart';
import '../widgets/mood_option_picker.dart';

class CheckInScreen extends StatefulWidget {
  const CheckInScreen({super.key});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  final List<ChatMessage> _messages = [];
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _startConversation();
  }

  void _startConversation() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _addAssistantMessage(
      "Hey! 👋 I'm here to check in with you. How are you feeling right now?",
      options: [
        ChatOption(id: 'great', label: '😊 Great', value: 1),
        ChatOption(id: 'okay', label: '😐 Okay', value: 2),
        ChatOption(id: 'notgood', label: '😔 Not so good', value: 3),
        ChatOption(id: 'struggling', label: '😢 Struggling', value: 4),
      ],
    );
  }

  void _addAssistantMessage(String content, {List<ChatOption>? options}) {
    setState(() {
      _isTyping = true;
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _isTyping = false;
          _messages.add(ChatMessage(
            content: content,
            isUser: false,
            options: options,
            timestamp: DateTime.now(),
          ));
        });
        _scrollToBottom();
      }
    });
  }

  void _handleOptionSelected(ChatOption option) {
    setState(() {
      _messages.add(ChatMessage(
        content: option.label,
        isUser: true,
        timestamp: DateTime.now(),
      ));
      // Disable options in previous message
      if (_messages.length > 1) {
        final lastAssistantMsg = _messages[_messages.length - 2];
        lastAssistantMsg.optionsDisabled = true;
      }
      _currentStep++;
    });

    _scrollToBottom();
    _handleResponse(option);
  }

  void _handleResponse(ChatOption option) {
    switch (_currentStep) {
      case 1:
        if (option.value >= 3) {
          // Not good or struggling
          _addAssistantMessage(
            "I hear you. It's okay to not feel okay sometimes. 💙\n\nCan you tell me a bit more about what's going on?",
            options: [
              ChatOption(id: 'school', label: '📚 School/Exams', value: 1),
              ChatOption(id: 'relationships', label: '💔 Relationships', value: 2),
              ChatOption(id: 'sleep', label: '😴 Sleep issues', value: 3),
              ChatOption(id: 'general', label: '🌀 Just stressed', value: 4),
            ],
          );
        } else {
          _addAssistantMessage(
            "That's wonderful to hear! 🌟\n\nWhat's been going well for you lately?",
            options: [
              ChatOption(id: 'good_happened', label: '✨ Something good happened', value: 1),
              ChatOption(id: 'positive', label: '😊 Just feeling positive', value: 2),
              ChatOption(id: 'progress', label: '📈 Made progress', value: 3),
            ],
          );
        }
        break;
      case 2:
        _addAssistantMessage(
          "Thanks for sharing. On a scale of 1-10, how manageable does everything feel right now?\n\n(1 = very overwhelming, 10 = totally manageable)",
        );
        setState(() {
          _messages.add(ChatMessage(
            content: '',
            isUser: false,
            showSlider: true,
            timestamp: DateTime.now(),
          ));
        });
        break;
      case 3:
        _showCheckInSummary();
        break;
    }
  }

  void _handleSliderSubmit(int value) {
    setState(() {
      _messages.add(ChatMessage(
        content: 'I feel like a $value out of 10',
        isUser: true,
        timestamp: DateTime.now(),
      ));
      _currentStep++;
    });
    _scrollToBottom();

    if (value <= 3) {
      _addAssistantMessage(
        "I can see things feel quite overwhelming right now. That's really difficult.\n\nWould you like to try something that might help you feel a bit calmer?",
        options: [
          ChatOption(id: 'breathing', label: '🫁 Try breathing exercise', value: 1),
          ChatOption(id: 'talk', label: '💬 Talk to someone', value: 2),
          ChatOption(id: 'later', label: '⏰ Maybe later', value: 3),
        ],
      );
    } else {
      _addAssistantMessage(
        "You're handling things fairly well! 💪\n\nWould you like some tips to maintain your well-being?",
        options: [
          ChatOption(id: 'tips', label: '💡 Yes, show me tips', value: 1),
          ChatOption(id: 'log', label: '📝 Just log my mood', value: 2),
          ChatOption(id: 'done', label: '✅ I\'m done for today', value: 3),
        ],
      );
    }
  }

  void _handleTextSubmit(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(
        content: text,
        isUser: true,
        timestamp: DateTime.now(),
      ));
    });
    _textController.clear();
    _scrollToBottom();

    // Analyze and respond
    Future.delayed(const Duration(milliseconds: 500), () {
      _addAssistantMessage(
        "Thank you for sharing that with me. 💙",
      );
    });
  }

  void _showCheckInSummary() {
    _addAssistantMessage(
      "Great job completing your check-in! 🎉\n\nHere's a quick summary:\n\n✅ Check-in complete\n📊 Well-being score: Good\n💡 Tip: Try the 4-7-8 breathing technique if you feel stressed\n\nRemember, I'm here whenever you need to talk!",
    );
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Check-in'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.emergency_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.helplines),
            tooltip: 'Emergency Help',
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: BrainByteTheme.calmGradient,
        ),
        child: Column(
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: _currentStep / 4,
              backgroundColor: BrainByteTheme.surfaceLight,
              valueColor: const AlwaysStoppedAnimation<Color>(
                BrainByteTheme.primaryPurple,
              ),
            ),

            // Messages
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(BrainByteTheme.spacingM),
                itemCount: _messages.length + (_isTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  if (_isTyping && index == _messages.length) {
                    return const TypingIndicator();
                  }
                  final message = _messages[index];
                  if (message.showSlider) {
                    return MoodSliderWidget(
                      onSubmit: _handleSliderSubmit,
                    );
                  }
                  return ChatBubble(
                    message: message,
                    onOptionSelected: _handleOptionSelected,
                  );
                },
              ),
            ),

            // Input
            ChatInput(
              controller: _textController,
              onSubmit: _handleTextSubmit,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: BrainByteTheme.spacingS),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(BrainByteTheme.spacingM),
            decoration: BoxDecoration(
              color: BrainByteTheme.backgroundCard,
              borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDot(0),
                const SizedBox(width: 4),
                _buildDot(1),
                const SizedBox(width: 4),
                _buildDot(2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 600 + (index * 200)),
      builder: (context, value, child) {
        return Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: BrainByteTheme.primaryPurple.withOpacity(0.3 + value * 0.7),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}

class MoodSliderWidget extends StatefulWidget {
  final ValueChanged<int> onSubmit;

  const MoodSliderWidget({super.key, required this.onSubmit});

  @override
  State<MoodSliderWidget> createState() => _MoodSliderWidgetState();
}

class _MoodSliderWidgetState extends State<MoodSliderWidget> {
  double _value = 5;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingM),
      margin: const EdgeInsets.symmetric(vertical: BrainByteTheme.spacingS),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('😰', style: TextStyle(fontSize: 24)),
              Text(
                _value.round().toString(),
                style: BrainByteTheme.headingLarge.copyWith(
                  color: _getSliderColor(),
                ),
              ),
              const Text('😊', style: TextStyle(fontSize: 24)),
            ],
          ),
          Slider(
            value: _value,
            min: 1,
            max: 10,
            divisions: 9,
            activeColor: _getSliderColor(),
            onChanged: (value) {
              setState(() => _value = value);
            },
          ),
          ElevatedButton(
            onPressed: () => widget.onSubmit(_value.round()),
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  Color _getSliderColor() {
    if (_value <= 3) return BrainByteTheme.moodBad;
    if (_value <= 5) return BrainByteTheme.moodOkay;
    if (_value <= 7) return BrainByteTheme.moodGood;
    return BrainByteTheme.moodExcellent;
  }
}
