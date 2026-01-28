import 'package:flutter/material.dart';
import 'package:brainbyte/core/config/theme_config.dart';
import 'journal_entry_screen.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  final List<JournalEntry> _entries = [
    JournalEntry(
      id: '1',
      title: 'Feeling better today',
      content: 'Had a good conversation with a friend. Feeling more optimistic about the upcoming exams.',
      mood: '😊',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      tags: ['gratitude', 'friends'],
    ),
    JournalEntry(
      id: '2',
      title: 'Stressful morning',
      content: 'Woke up feeling anxious about the project deadline. Used breathing exercises which helped.',
      mood: '😰',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      tags: ['stress', 'coping'],
    ),
    JournalEntry(
      id: '3',
      title: 'Small wins',
      content: 'Completed my assignment on time! Celebrating small victories.',
      mood: '🎉',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      tags: ['achievement', 'motivation'],
    ),
  ];

  final List<String> _prompts = [
    '💭 What are you grateful for today?',
    '🌟 What made you smile recently?',
    '💪 What challenge did you overcome?',
    '🎯 What are your goals for tomorrow?',
    '💙 How are you feeling right now?',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Journal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Search functionality
            },
          ),
        ],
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
              // Writing prompt
              _buildPromptCard(),
              const SizedBox(height: BrainByteTheme.spacingL),
              
              // Stats
              _buildStatsRow(),
              const SizedBox(height: BrainByteTheme.spacingL),
              
              // Entries
              Text('Recent Entries', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              ..._entries.map((entry) => _buildEntryCard(entry)),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToNewEntry(),
        backgroundColor: BrainByteTheme.primaryPurple,
        icon: const Icon(Icons.edit),
        label: const Text('Write'),
      ),
    );
  }

  Widget _buildPromptCard() {
    final prompt = _prompts[DateTime.now().day % _prompts.length];
    
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingL),
      decoration: BoxDecoration(
        gradient: BrainByteTheme.primaryGradient,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
        boxShadow: BrainByteTheme.glowShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Today\'s Prompt',
            style: BrainByteTheme.bodySmall.copyWith(
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: BrainByteTheme.spacingS),
          Text(
            prompt,
            style: BrainByteTheme.headingSmall.copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(height: BrainByteTheme.spacingM),
          ElevatedButton(
            onPressed: () => _navigateToNewEntry(prompt: prompt),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: BrainByteTheme.primaryPurple,
            ),
            child: const Text('Start Writing'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard('📝', '${_entries.length}', 'Entries'),
        ),
        const SizedBox(width: BrainByteTheme.spacingM),
        Expanded(
          child: _buildStatCard('🔥', '7', 'Day Streak'),
        ),
        const SizedBox(width: BrainByteTheme.spacingM),
        Expanded(
          child: _buildStatCard('⏱️', '15m', 'This Week'),
        ),
      ],
    );
  }

  Widget _buildStatCard(String emoji, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingM),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 4),
          Text(value, style: BrainByteTheme.headingSmall),
          Text(
            label,
            style: BrainByteTheme.bodySmall.copyWith(
              color: BrainByteTheme.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEntryCard(JournalEntry entry) {
    return GestureDetector(
      onTap: () => _navigateToEntry(entry),
      child: Container(
        margin: const EdgeInsets.only(bottom: BrainByteTheme.spacingM),
        padding: const EdgeInsets.all(BrainByteTheme.spacingM),
        decoration: BoxDecoration(
          color: BrainByteTheme.backgroundCard,
          borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(entry.mood, style: const TextStyle(fontSize: 32)),
            const SizedBox(width: BrainByteTheme.spacingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(entry.title, style: BrainByteTheme.buttonText),
                      Text(
                        _formatDate(entry.timestamp),
                        style: BrainByteTheme.bodySmall.copyWith(
                          color: BrainByteTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    entry.content,
                    style: BrainByteTheme.bodySmall.copyWith(
                      color: BrainByteTheme.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: BrainByteTheme.spacingS),
                  Wrap(
                    spacing: 4,
                    children: entry.tags.map((tag) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: BrainByteTheme.surfaceLight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '#$tag',
                          style: BrainByteTheme.bodySmall.copyWith(
                            color: BrainByteTheme.primaryPurpleLight,
                            fontSize: 10,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    
    if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}d ago';
    } else {
      return '${date.day}/${date.month}';
    }
  }

  void _navigateToNewEntry({String? prompt}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => JournalEntryScreen(prompt: prompt),
      ),
    );
  }

  void _navigateToEntry(JournalEntry entry) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => JournalEntryScreen(entry: entry),
      ),
    );
  }
}

class JournalEntry {
  final String id;
  final String title;
  final String content;
  final String mood;
  final DateTime timestamp;
  final List<String> tags;

  JournalEntry({
    required this.id,
    required this.title,
    required this.content,
    required this.mood,
    required this.timestamp,
    required this.tags,
  });
}
