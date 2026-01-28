import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';

class ChatMessage {
  final String content;
  final bool isUser;
  final List<ChatOption>? options;
  final DateTime timestamp;
  final bool showSlider;
  bool optionsDisabled;

  ChatMessage({
    required this.content,
    required this.isUser,
    this.options,
    required this.timestamp,
    this.showSlider = false,
    this.optionsDisabled = false,
  });
}

class ChatOption {
  final String id;
  final String label;
  final int value;

  ChatOption({
    required this.id,
    required this.label,
    required this.value,
  });
}

class ChatBubble extends StatelessWidget {
  final ChatMessage message;
  final ValueChanged<ChatOption>? onOptionSelected;

  const ChatBubble({
    super.key,
    required this.message,
    this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: BrainByteTheme.spacingS),
      child: message.isUser ? _buildUserBubble() : _buildAssistantBubble(),
    );
  }

  Widget _buildUserBubble() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        const SizedBox(width: 60),
        Flexible(
          child: Container(
            padding: const EdgeInsets.all(BrainByteTheme.spacingM),
            decoration: BoxDecoration(
              gradient: BrainByteTheme.primaryGradient,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(BrainByteTheme.radiusLarge),
                topRight: Radius.circular(BrainByteTheme.radiusLarge),
                bottomLeft: Radius.circular(BrainByteTheme.radiusLarge),
                bottomRight: Radius.circular(BrainByteTheme.radiusSmall),
              ),
            ),
            child: Text(
              message.content,
              style: BrainByteTheme.bodyMedium.copyWith(
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAssistantBubble() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Avatar
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: BrainByteTheme.backgroundCard,
            shape: BoxShape.circle,
            border: Border.all(
              color: BrainByteTheme.primaryPurple.withOpacity(0.3),
            ),
          ),
          child: const Center(
            child: Text('🧠', style: TextStyle(fontSize: 18)),
          ),
        ),
        const SizedBox(width: BrainByteTheme.spacingS),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(BrainByteTheme.spacingM),
                decoration: BoxDecoration(
                  color: BrainByteTheme.backgroundCard,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(BrainByteTheme.radiusSmall),
                    topRight: Radius.circular(BrainByteTheme.radiusLarge),
                    bottomLeft: Radius.circular(BrainByteTheme.radiusLarge),
                    bottomRight: Radius.circular(BrainByteTheme.radiusLarge),
                  ),
                ),
                child: Text(
                  message.content,
                  style: BrainByteTheme.bodyMedium.copyWith(
                    color: BrainByteTheme.textPrimary,
                  ),
                ),
              ),
              if (message.options != null && !message.optionsDisabled) ...[
                const SizedBox(height: BrainByteTheme.spacingS),
                Wrap(
                  spacing: BrainByteTheme.spacingS,
                  runSpacing: BrainByteTheme.spacingS,
                  children: message.options!.map((option) {
                    return _buildOptionChip(option);
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 60),
      ],
    );
  }

  Widget _buildOptionChip(ChatOption option) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onOptionSelected?.call(option),
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusRound),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: BrainByteTheme.spacingM,
            vertical: BrainByteTheme.spacingS,
          ),
          decoration: BoxDecoration(
            color: BrainByteTheme.surfaceLight,
            borderRadius: BorderRadius.circular(BrainByteTheme.radiusRound),
            border: Border.all(
              color: BrainByteTheme.primaryPurple.withOpacity(0.3),
            ),
          ),
          child: Text(
            option.label,
            style: BrainByteTheme.bodySmall.copyWith(
              color: BrainByteTheme.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
