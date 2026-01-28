import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';

class MoodLogScreen extends StatefulWidget {
  const MoodLogScreen({super.key});

  @override
  State<MoodLogScreen> createState() => _MoodLogScreenState();
}

class _MoodLogScreenState extends State<MoodLogScreen> {
  int _selectedMood = 3;
  final List<String> _selectedEmotions = [];
  final TextEditingController _noteController = TextEditingController();

  final List<Map<String, dynamic>> _moods = [
    {'value': 1, 'emoji': '😢', 'label': 'Very Low', 'color': BrainByteTheme.moodBad},
    {'value': 2, 'emoji': '😔', 'label': 'Low', 'color': BrainByteTheme.moodLow},
    {'value': 3, 'emoji': '😐', 'label': 'Okay', 'color': BrainByteTheme.moodOkay},
    {'value': 4, 'emoji': '🙂', 'label': 'Good', 'color': BrainByteTheme.moodGood},
    {'value': 5, 'emoji': '😊', 'label': 'Great', 'color': BrainByteTheme.moodExcellent},
  ];

  final List<Map<String, String>> _emotions = [
    {'id': 'anxious', 'emoji': '😰', 'label': 'Anxious'},
    {'id': 'stressed', 'emoji': '😫', 'label': 'Stressed'},
    {'id': 'sad', 'emoji': '😢', 'label': 'Sad'},
    {'id': 'angry', 'emoji': '😠', 'label': 'Angry'},
    {'id': 'tired', 'emoji': '😴', 'label': 'Tired'},
    {'id': 'hopeful', 'emoji': '🌟', 'label': 'Hopeful'},
    {'id': 'calm', 'emoji': '😌', 'label': 'Calm'},
    {'id': 'happy', 'emoji': '😄', 'label': 'Happy'},
    {'id': 'motivated', 'emoji': '💪', 'label': 'Motivated'},
    {'id': 'grateful', 'emoji': '🙏', 'label': 'Grateful'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Log Your Mood'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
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
              // Mood selection
              Text(
                'How are you feeling?',
                style: BrainByteTheme.headingSmall,
              ),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildMoodSelector(),
              const SizedBox(height: BrainByteTheme.spacingXL),

              // Emotions
              Text(
                'What emotions describe this? (optional)',
                style: BrainByteTheme.headingSmall,
              ),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildEmotionGrid(),
              const SizedBox(height: BrainByteTheme.spacingXL),

              // Note
              Text(
                'Add a note (optional)',
                style: BrainByteTheme.headingSmall,
              ),
              const SizedBox(height: BrainByteTheme.spacingM),
              TextField(
                controller: _noteController,
                maxLines: 3,
                style: BrainByteTheme.bodyMedium,
                decoration: InputDecoration(
                  hintText: 'What\'s on your mind?',
                  hintStyle: BrainByteTheme.bodyMedium.copyWith(
                    color: BrainByteTheme.textMuted,
                  ),
                ),
              ),
              const SizedBox(height: BrainByteTheme.spacingXL),

              // Save button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _saveMood,
                  child: const Text('Save Mood'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoodSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: _moods.map((mood) {
        final isSelected = _selectedMood == mood['value'];
        return GestureDetector(
          onTap: () => setState(() => _selectedMood = mood['value']),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 60,
            height: 80,
            decoration: BoxDecoration(
              color: isSelected
                  ? (mood['color'] as Color).withOpacity(0.2)
                  : BrainByteTheme.backgroundCard,
              borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
              border: Border.all(
                color: isSelected
                    ? mood['color'] as Color
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  mood['emoji'],
                  style: TextStyle(fontSize: isSelected ? 32 : 28),
                ),
                const SizedBox(height: 4),
                Text(
                  mood['label'],
                  style: BrainByteTheme.bodySmall.copyWith(
                    color: isSelected
                        ? mood['color'] as Color
                        : BrainByteTheme.textMuted,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEmotionGrid() {
    return Wrap(
      spacing: BrainByteTheme.spacingS,
      runSpacing: BrainByteTheme.spacingS,
      children: _emotions.map((emotion) {
        final isSelected = _selectedEmotions.contains(emotion['id']);
        return GestureDetector(
          onTap: () {
            setState(() {
              if (isSelected) {
                _selectedEmotions.remove(emotion['id']);
              } else {
                _selectedEmotions.add(emotion['id']!);
              }
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: BrainByteTheme.spacingM,
              vertical: BrainByteTheme.spacingS,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? BrainByteTheme.primaryPurple.withOpacity(0.2)
                  : BrainByteTheme.backgroundCard,
              borderRadius: BorderRadius.circular(BrainByteTheme.radiusRound),
              border: Border.all(
                color: isSelected
                    ? BrainByteTheme.primaryPurple
                    : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(emotion['emoji']!),
                const SizedBox(width: 4),
                Text(
                  emotion['label']!,
                  style: BrainByteTheme.bodySmall,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  void _saveMood() {
    // TODO: Save mood to database
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Mood logged! 🎉'),
        backgroundColor: BrainByteTheme.accentTeal,
      ),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }
}
