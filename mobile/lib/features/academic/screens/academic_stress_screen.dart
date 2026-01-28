import 'package:flutter/material.dart';
import 'package:brainbyte/core/config/theme_config.dart';

class AcademicStressScreen extends StatefulWidget {
  const AcademicStressScreen({super.key});

  @override
  State<AcademicStressScreen> createState() => _AcademicStressScreenState();
}

class _AcademicStressScreenState extends State<AcademicStressScreen> {
  int? _selectedStressLevel;
  
  final List<Map<String, dynamic>> _upcomingDeadlines = [
    {
      'title': 'Math Final Exam',
      'date': 'Dec 15',
      'daysLeft': 5,
      'stress': 'high',
    },
    {
      'title': 'Project Submission',
      'date': 'Dec 18',
      'daysLeft': 8,
      'stress': 'medium',
    },
    {
      'title': 'Research Paper',
      'date': 'Dec 20',
      'daysLeft': 10,
      'stress': 'low',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Academic Stress'),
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
              // Quick stress check
              _buildQuickStressCheck(),
              const SizedBox(height: BrainByteTheme.spacingL),
              
              // Upcoming deadlines
              Text('Upcoming Deadlines', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              ..._upcomingDeadlines.map(_buildDeadlineCard),
              
              const SizedBox(height: BrainByteTheme.spacingL),
              
              // Exam anxiety tips
              Text('Exam Anxiety Tips', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildTipsSection(),
              
              const SizedBox(height: BrainByteTheme.spacingL),
              
              // Study techniques
              Text('Recommended Techniques', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildTechniquesGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStressCheck() {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingL),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            BrainByteTheme.primaryPurple.withOpacity(0.3),
            BrainByteTheme.accentBlue.withOpacity(0.2),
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
              const Text('📚', style: TextStyle(fontSize: 28)),
              const SizedBox(width: BrainByteTheme.spacingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'How stressed are you about studies?',
                      style: BrainByteTheme.buttonText,
                    ),
                    Text(
                      'Tap to rate your current level',
                      style: BrainByteTheme.bodySmall.copyWith(
                        color: BrainByteTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: BrainByteTheme.spacingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(5, (index) {
              final level = index + 1;
              final isSelected = _selectedStressLevel == level;
              final colors = [
                BrainByteTheme.moodExcellent,
                BrainByteTheme.moodGood,
                BrainByteTheme.moodOkay,
                BrainByteTheme.moodLow,
                BrainByteTheme.moodBad,
              ];
              final labels = ['Calm', 'Mild', 'Moderate', 'High', 'Extreme'];
              
              return GestureDetector(
                onTap: () => setState(() => _selectedStressLevel = level),
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? colors[index]
                            : colors[index].withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? Colors.white : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '$level',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : colors[index],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      labels[index],
                      style: BrainByteTheme.bodySmall.copyWith(
                        fontSize: 10,
                        color: isSelected
                            ? BrainByteTheme.textPrimary
                            : BrainByteTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
          if (_selectedStressLevel != null && _selectedStressLevel! >= 4) ...[
            const SizedBox(height: BrainByteTheme.spacingM),
            Container(
              padding: const EdgeInsets.all(BrainByteTheme.spacingM),
              decoration: BoxDecoration(
                color: BrainByteTheme.riskHigh.withOpacity(0.2),
                borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
              ),
              child: Row(
                children: [
                  const Text('💙', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: BrainByteTheme.spacingS),
                  Expanded(
                    child: Text(
                      'It\'s okay to feel overwhelmed. Try a breathing exercise or talk to someone.',
                      style: BrainByteTheme.bodySmall.copyWith(
                        color: BrainByteTheme.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDeadlineCard(Map<String, dynamic> deadline) {
    Color stressColor;
    switch (deadline['stress']) {
      case 'high':
        stressColor = BrainByteTheme.riskHigh;
        break;
      case 'medium':
        stressColor = BrainByteTheme.riskModerate;
        break;
      default:
        stressColor = BrainByteTheme.riskLow;
    }
    
    return Container(
      margin: const EdgeInsets.only(bottom: BrainByteTheme.spacingM),
      padding: const EdgeInsets.all(BrainByteTheme.spacingM),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
        border: Border(
          left: BorderSide(
            color: stressColor,
            width: 4,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(deadline['title'], style: BrainByteTheme.buttonText),
                Text(
                  deadline['date'],
                  style: BrainByteTheme.bodySmall.copyWith(
                    color: BrainByteTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: stressColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${deadline['daysLeft']} days',
              style: BrainByteTheme.bodySmall.copyWith(
                color: stressColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipsSection() {
    final tips = [
      {'emoji': '😮‍💨', 'tip': 'Practice deep breathing before exams'},
      {'emoji': '🚶', 'tip': 'Take short breaks every 25 minutes'},
      {'emoji': '💤', 'tip': 'Get 7-8 hours of sleep before exam day'},
      {'emoji': '🥗', 'tip': 'Eat brain-healthy foods (nuts, berries)'},
      {'emoji': '📱', 'tip': 'Limit social media during study sessions'},
    ];
    
    return Container(
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
      ),
      child: Column(
        children: tips.map((tip) {
          return ListTile(
            leading: Text(tip['emoji']!, style: const TextStyle(fontSize: 24)),
            title: Text(
              tip['tip']!,
              style: BrainByteTheme.bodyMedium.copyWith(
                color: BrainByteTheme.textPrimary,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTechniquesGrid() {
    final techniques = [
      {'emoji': '🍅', 'title': 'Pomodoro', 'desc': '25 min focus'},
      {'emoji': '🗺️', 'title': 'Mind Map', 'desc': 'Visual notes'},
      {'emoji': '🎯', 'title': 'Chunking', 'desc': 'Break down topics'},
      {'emoji': '📝', 'title': 'Active Recall', 'desc': 'Test yourself'},
    ];
    
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: BrainByteTheme.spacingM,
      mainAxisSpacing: BrainByteTheme.spacingM,
      childAspectRatio: 1.3,
      children: techniques.map((tech) {
        return Container(
          padding: const EdgeInsets.all(BrainByteTheme.spacingM),
          decoration: BoxDecoration(
            color: BrainByteTheme.backgroundCard,
            borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(tech['emoji']!, style: const TextStyle(fontSize: 32)),
              const SizedBox(height: 8),
              Text(tech['title']!, style: BrainByteTheme.buttonText),
              Text(
                tech['desc']!,
                style: BrainByteTheme.bodySmall.copyWith(
                  color: BrainByteTheme.textMuted,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
