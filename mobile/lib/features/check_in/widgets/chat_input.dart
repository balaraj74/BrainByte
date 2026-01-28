import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';

class ChatInput extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onSubmit;

  const ChatInput({
    super.key,
    required this.controller,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingM),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        border: Border(
          top: BorderSide(
            color: BrainByteTheme.surfaceLight,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: BrainByteTheme.surfaceMedium,
                  borderRadius: BorderRadius.circular(
                    BrainByteTheme.radiusRound,
                  ),
                ),
                child: TextField(
                  controller: controller,
                  style: BrainByteTheme.bodyMedium,
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    hintStyle: BrainByteTheme.bodyMedium.copyWith(
                      color: BrainByteTheme.textMuted,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: BrainByteTheme.spacingM,
                      vertical: BrainByteTheme.spacingM,
                    ),
                  ),
                  textCapitalization: TextCapitalization.sentences,
                  onSubmitted: onSubmit,
                ),
              ),
            ),
            const SizedBox(width: BrainByteTheme.spacingS),
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: BrainByteTheme.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(Icons.send, color: Colors.white, size: 20),
                onPressed: () {
                  if (controller.text.trim().isNotEmpty) {
                    onSubmit(controller.text);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
