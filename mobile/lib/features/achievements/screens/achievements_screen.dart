import 'package:flutter/material.dart';
import 'package:brainbyte/core/config/theme_config.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Achievements'),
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
              // Streak card
              _buildStreakCard(),
              const SizedBox(height: BrainByteTheme.spacingL),
              
              // Points and level
              _buildPointsCard(),
              const SizedBox(height: BrainByteTheme.spacingL),
              
              // Achievements unlocked
              Text('Unlocked 🎉', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildAchievementsList(unlocked: true),
              const SizedBox(height: BrainByteTheme.spacingL),
              
              // Locked achievements
              Text('Keep Going 🔒', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildAchievementsList(unlocked: false),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStreakCard() {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingL),
      decoration: BoxDecoration(
        gradient: BrainByteTheme.primaryGradient,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
        boxShadow: BrainByteTheme.glowShadow,
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text('🔥', style: TextStyle(fontSize: 42)),
            ),
          ),
          const SizedBox(width: BrainByteTheme.spacingL),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '7 Day Streak!',
                  style: BrainByteTheme.headingMedium.copyWith(
                    color: Colors.white,
                  ),
                ),
                Text(
                  'You\'ve checked in every day this week!',
                  style: BrainByteTheme.bodyMedium.copyWith(
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: BrainByteTheme.spacingS),
                Row(
                  children: List.generate(7, (index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 4),
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Center(
                        child: Text('✓', style: TextStyle(color: BrainByteTheme.primaryPurple)),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPointsCard() {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingL),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                const Text('⭐', style: TextStyle(fontSize: 32)),
                const SizedBox(height: 8),
                Text('1,250', style: BrainByteTheme.headingMedium),
                Text(
                  'Total Points',
                  style: BrainByteTheme.bodySmall.copyWith(
                    color: BrainByteTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 1,
            height: 60,
            color: BrainByteTheme.surfaceLight,
          ),
          Expanded(
            child: Column(
              children: [
                const Text('🏆', style: TextStyle(fontSize: 32)),
                const SizedBox(height: 8),
                Text('Level 5', style: BrainByteTheme.headingMedium),
                Text(
                  'Mindful Explorer',
                  style: BrainByteTheme.bodySmall.copyWith(
                    color: BrainByteTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 1,
            height: 60,
            color: BrainByteTheme.surfaceLight,
          ),
          Expanded(
            child: Column(
              children: [
                const Text('🎖️', style: TextStyle(fontSize: 32)),
                const SizedBox(height: 8),
                Text('8', style: BrainByteTheme.headingMedium),
                Text(
                  'Badges',
                  style: BrainByteTheme.bodySmall.copyWith(
                    color: BrainByteTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsList({required bool unlocked}) {
    final achievements = unlocked ? [
      {'emoji': '🌅', 'title': 'Early Bird', 'desc': 'Complete morning check-ins 5 days in a row', 'points': 100},
      {'emoji': '😌', 'title': 'Zen Master', 'desc': 'Complete 10 breathing exercises', 'points': 150},
      {'emoji': '📝', 'title': 'Journal Keeper', 'desc': 'Write 7 journal entries', 'points': 120},
      {'emoji': '🔥', 'title': 'Week Warrior', 'desc': 'Maintain a 7-day streak', 'points': 200},
      {'emoji': '💪', 'title': 'Mood Tracker', 'desc': 'Log your mood 30 times', 'points': 180},
    ] : [
      {'emoji': '🌟', 'title': 'Rising Star', 'desc': 'Reach Level 10', 'points': 500, 'progress': 0.5},
      {'emoji': '🧘', 'title': 'Meditation Master', 'desc': 'Complete 50 breathing sessions', 'points': 300, 'progress': 0.2},
      {'emoji': '📚', 'title': 'Academic Hero', 'desc': 'Use academic stress tools 20 times', 'points': 250, 'progress': 0.35},
      {'emoji': '🌈', 'title': 'Rainbow Mood', 'desc': 'Experience all mood types', 'points': 100, 'progress': 0.7},
    ];

    return Column(
      children: achievements.map((achievement) {
        return Container(
          margin: const EdgeInsets.only(bottom: BrainByteTheme.spacingM),
          padding: const EdgeInsets.all(BrainByteTheme.spacingM),
          decoration: BoxDecoration(
            color: BrainByteTheme.backgroundCard,
            borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
            border: unlocked ? Border.all(
              color: BrainByteTheme.accentTeal.withOpacity(0.3),
            ) : null,
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: unlocked
                      ? BrainByteTheme.accentTeal.withOpacity(0.2)
                      : BrainByteTheme.surfaceLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    achievement['emoji'] as String,
                    style: TextStyle(
                      fontSize: 28,
                      color: unlocked ? null : Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: BrainByteTheme.spacingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          achievement['title'] as String,
                          style: BrainByteTheme.buttonText.copyWith(
                            color: unlocked ? BrainByteTheme.textPrimary : BrainByteTheme.textMuted,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: unlocked
                                ? BrainByteTheme.accentTeal.withOpacity(0.2)
                                : BrainByteTheme.surfaceLight,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '+${achievement['points']}',
                            style: BrainByteTheme.bodySmall.copyWith(
                              color: unlocked
                                  ? BrainByteTheme.accentTeal
                                  : BrainByteTheme.textMuted,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      achievement['desc'] as String,
                      style: BrainByteTheme.bodySmall.copyWith(
                        color: BrainByteTheme.textMuted,
                      ),
                    ),
                    if (!unlocked && achievement.containsKey('progress')) ...[
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: achievement['progress'] as double,
                          backgroundColor: BrainByteTheme.surfaceLight,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            BrainByteTheme.primaryPurple,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
