import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';

class ToolkitScreen extends StatelessWidget {
  const ToolkitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coping Toolkit'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: BrainByteTheme.calmGradient,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(BrainByteTheme.spacingL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // AI Recommended
              _buildRecommendedSection(),
              const SizedBox(height: BrainByteTheme.spacingL),

              // Categories
              Text('Categories', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildCategories(),
              const SizedBox(height: BrainByteTheme.spacingL),

              // All Tools
              Text('All Tools', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildToolsList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecommendedSection() {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingM),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            BrainByteTheme.primaryPurple.withOpacity(0.3),
            BrainByteTheme.accentTeal.withOpacity(0.2),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('✨', style: TextStyle(fontSize: 24)),
              const SizedBox(width: BrainByteTheme.spacingS),
              Text('Recommended for You', style: BrainByteTheme.buttonText),
            ],
          ),
          const SizedBox(height: BrainByteTheme.spacingS),
          Text(
            'Based on your recent check-ins',
            style: BrainByteTheme.bodySmall.copyWith(
              color: BrainByteTheme.textSecondary,
            ),
          ),
          const SizedBox(height: BrainByteTheme.spacingM),
          _buildToolCard(
            emoji: '🫁',
            title: '4-7-8 Breathing',
            duration: '3 min',
            description: 'Calm your nervous system',
            isRecommended: true,
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    final categories = [
      {'emoji': '🫁', 'title': 'Breathing', 'count': '5'},
      {'emoji': '📝', 'title': 'Journaling', 'count': '8'},
      {'emoji': '😴', 'title': 'Sleep', 'count': '6'},
      {'emoji': '🎯', 'title': 'Focus', 'count': '4'},
    ];

    return Row(
      children: categories.map((cat) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: BrainByteTheme.spacingS),
            padding: const EdgeInsets.all(BrainByteTheme.spacingM),
            decoration: BoxDecoration(
              color: BrainByteTheme.backgroundCard,
              borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
            ),
            child: Column(
              children: [
                Text(cat['emoji']!, style: const TextStyle(fontSize: 28)),
                const SizedBox(height: BrainByteTheme.spacingXS),
                Text(
                  cat['title']!,
                  style: BrainByteTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
                Text(
                  cat['count']!,
                  style: BrainByteTheme.bodySmall.copyWith(
                    color: BrainByteTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildToolsList() {
    final tools = [
      {
        'emoji': '🫁',
        'title': '4-7-8 Breathing',
        'duration': '3 min',
        'description': 'Inhale 4s, hold 7s, exhale 8s',
      },
      {
        'emoji': '🧘',
        'title': 'Body Scan',
        'duration': '5 min',
        'description': 'Progressive relaxation',
      },
      {
        'emoji': '📝',
        'title': 'Gratitude Journal',
        'duration': '5 min',
        'description': 'List 3 things you\'re grateful for',
      },
      {
        'emoji': '🌙',
        'title': 'Sleep Story',
        'duration': '10 min',
        'description': 'Calming story for better sleep',
      },
      {
        'emoji': '🎯',
        'title': 'Focus Timer',
        'duration': '25 min',
        'description': 'Pomodoro technique',
      },
      {
        'emoji': '💭',
        'title': 'Thought Reframe',
        'duration': '5 min',
        'description': 'Challenge negative thoughts',
      },
    ];

    return Column(
      children: tools.map((tool) {
        return Padding(
          padding: const EdgeInsets.only(bottom: BrainByteTheme.spacingS),
          child: _buildToolCard(
            emoji: tool['emoji']!,
            title: tool['title']!,
            duration: tool['duration']!,
            description: tool['description']!,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildToolCard({
    required String emoji,
    required String title,
    required String duration,
    required String description,
    bool isRecommended = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingM),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
        border: isRecommended
            ? Border.all(color: BrainByteTheme.primaryPurple.withOpacity(0.3))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: BrainByteTheme.surfaceLight,
              borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: BrainByteTheme.spacingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(title, style: BrainByteTheme.buttonText),
                    const SizedBox(width: BrainByteTheme.spacingS),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: BrainByteTheme.surfaceLight,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        duration,
                        style: BrainByteTheme.bodySmall.copyWith(
                          fontSize: 10,
                          color: BrainByteTheme.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  description,
                  style: BrainByteTheme.bodySmall.copyWith(
                    color: BrainByteTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.play_circle_fill,
            color: BrainByteTheme.primaryPurple,
            size: 40,
          ),
        ],
      ),
    );
  }
}
