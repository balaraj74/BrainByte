import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';

class MoodHistoryScreen extends StatelessWidget {
  const MoodHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood History'),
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
              // Weekly overview
              _buildWeeklyOverview(),
              const SizedBox(height: BrainByteTheme.spacingL),

              // Trends
              _buildTrendsCard(),
              const SizedBox(height: BrainByteTheme.spacingL),

              // Recent entries
              Text('Recent Entries', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildRecentEntries(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeeklyOverview() {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingM),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('This Week', style: BrainByteTheme.headingSmall),
          const SizedBox(height: BrainByteTheme.spacingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildDayMood('M', '😊', true),
              _buildDayMood('T', '🙂', true),
              _buildDayMood('W', '😐', true),
              _buildDayMood('T', '😔', true),
              _buildDayMood('F', '🙂', true),
              _buildDayMood('S', '😊', true),
              _buildDayMood('S', '?', false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDayMood(String day, String emoji, bool logged) {
    return Column(
      children: [
        Text(
          day,
          style: BrainByteTheme.bodySmall.copyWith(
            color: BrainByteTheme.textMuted,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: logged
                ? BrainByteTheme.surfaceLight
                : BrainByteTheme.surfaceMedium,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              emoji,
              style: TextStyle(
                fontSize: logged ? 24 : 16,
                color: logged ? null : BrainByteTheme.textMuted,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTrendsCard() {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingM),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Insights', style: BrainByteTheme.headingSmall),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: BrainByteTheme.spacingS,
                  vertical: BrainByteTheme.spacingXS,
                ),
                decoration: BoxDecoration(
                  color: BrainByteTheme.moodGood.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(BrainByteTheme.radiusSmall),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.trending_up,
                      size: 16,
                      color: BrainByteTheme.moodGood,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '+12%',
                      style: BrainByteTheme.bodySmall.copyWith(
                        color: BrainByteTheme.moodGood,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: BrainByteTheme.spacingM),
          _buildInsightItem(
            '🌟',
            'Best day: Monday',
            'You felt most positive at the start of the week',
          ),
          const SizedBox(height: BrainByteTheme.spacingS),
          _buildInsightItem(
            '😴',
            'Common emotion: Tired',
            'Consider improving your sleep routine',
          ),
          const SizedBox(height: BrainByteTheme.spacingS),
          _buildInsightItem(
            '📈',
            'Overall trend: Improving',
            'Your mood has improved 12% this week',
          ),
        ],
      ),
    );
  }

  Widget _buildInsightItem(String emoji, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(emoji, style: const TextStyle(fontSize: 20)),
        const SizedBox(width: BrainByteTheme.spacingM),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: BrainByteTheme.bodyMedium),
              Text(
                description,
                style: BrainByteTheme.bodySmall.copyWith(
                  color: BrainByteTheme.textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecentEntries() {
    final entries = [
      {'date': 'Today, 10:30 AM', 'mood': '😊', 'note': 'Feeling good today!'},
      {'date': 'Yesterday, 8:00 PM', 'mood': '😔', 'note': 'Stressed about exams'},
      {'date': 'Jan 25, 9:15 AM', 'mood': '🙂', 'note': 'Morning was calm'},
    ];

    return Column(
      children: entries.map((entry) {
        return Container(
          margin: const EdgeInsets.only(bottom: BrainByteTheme.spacingS),
          padding: const EdgeInsets.all(BrainByteTheme.spacingM),
          decoration: BoxDecoration(
            color: BrainByteTheme.backgroundCard,
            borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
          ),
          child: Row(
            children: [
              Text(entry['mood']!, style: const TextStyle(fontSize: 32)),
              const SizedBox(width: BrainByteTheme.spacingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry['date']!,
                      style: BrainByteTheme.bodySmall.copyWith(
                        color: BrainByteTheme.textMuted,
                      ),
                    ),
                    Text(entry['note']!, style: BrainByteTheme.bodyMedium),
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
