import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/widgets/primary_button.dart';

class CrisisScreen extends StatefulWidget {
  const CrisisScreen({super.key});

  @override
  State<CrisisScreen> createState() => _CrisisScreenState();
}

class _CrisisScreenState extends State<CrisisScreen> {
  int _breathCount = 0;
  bool _isBreathing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              BrainByteTheme.backgroundDark,
              BrainByteTheme.primaryPurple.withOpacity(0.2),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(BrainByteTheme.spacingL),
            child: Column(
              children: [
                // Close button
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                    color: BrainByteTheme.textPrimary,
                  ),
                ),

                const Spacer(),

                // Grounding message
                Text(
                  '💙',
                  style: const TextStyle(fontSize: 64),
                ),
                const SizedBox(height: BrainByteTheme.spacingL),
                Text(
                  'You are safe right now',
                  style: BrainByteTheme.headingLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: BrainByteTheme.spacingS),
                Text(
                  'This moment will pass.\nLet\'s breathe together.',
                  style: BrainByteTheme.bodyMedium.copyWith(
                    color: BrainByteTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: BrainByteTheme.spacingXL),

                // Breathing circle
                _buildBreathingCircle(),

                const Spacer(),

                // Quick actions
                Row(
                  children: [
                    Expanded(
                      child: _buildQuickAction(
                        icon: Icons.phone,
                        label: 'Call Helpline',
                        color: BrainByteTheme.riskCrisis,
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.helplines,
                        ),
                      ),
                    ),
                    const SizedBox(width: BrainByteTheme.spacingM),
                    Expanded(
                      child: _buildQuickAction(
                        icon: Icons.person,
                        label: 'Text Someone',
                        color: BrainByteTheme.accentTeal,
                        onTap: () {
                          // TODO: Open contacts
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: BrainByteTheme.spacingM),

                // Grounding exercise button
                PrimaryButton(
                  text: '5-4-3-2-1 Grounding Exercise',
                  icon: Icons.self_improvement,
                  onPressed: () {
                    _showGroundingExercise(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBreathingCircle() {
    return GestureDetector(
      onTap: () {
        setState(() => _isBreathing = !_isBreathing);
      },
      child: AnimatedContainer(
        duration: const Duration(seconds: 4),
        width: _isBreathing ? 200 : 150,
        height: _isBreathing ? 200 : 150,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              BrainByteTheme.primaryPurple.withOpacity(0.3),
              BrainByteTheme.primaryPurple.withOpacity(0.1),
            ],
          ),
          border: Border.all(
            color: BrainByteTheme.primaryPurple,
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: BrainByteTheme.primaryPurple.withOpacity(0.3),
              blurRadius: 30,
              spreadRadius: 10,
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _isBreathing ? 'Breathe Out' : 'Breathe In',
                style: BrainByteTheme.bodyMedium.copyWith(
                  color: BrainByteTheme.textPrimary,
                ),
              ),
              Text(
                'Tap to toggle',
                style: BrainByteTheme.bodySmall.copyWith(
                  color: BrainByteTheme.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(BrainByteTheme.spacingM),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: BrainByteTheme.spacingS),
            Text(
              label,
              style: BrainByteTheme.buttonText.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }

  void _showGroundingExercise(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: BrainByteTheme.backgroundCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(BrainByteTheme.radiusXLarge),
        ),
      ),
      builder: (context) => const GroundingExerciseSheet(),
    );
  }
}

class GroundingExerciseSheet extends StatefulWidget {
  const GroundingExerciseSheet({super.key});

  @override
  State<GroundingExerciseSheet> createState() => _GroundingExerciseSheetState();
}

class _GroundingExerciseSheetState extends State<GroundingExerciseSheet> {
  int _currentStep = 0;

  final List<Map<String, String>> _steps = [
    {'emoji': '👀', 'title': '5 things you can SEE', 'example': 'Look around...'},
    {'emoji': '✋', 'title': '4 things you can TOUCH', 'example': 'Feel textures...'},
    {'emoji': '👂', 'title': '3 things you can HEAR', 'example': 'Listen closely...'},
    {'emoji': '👃', 'title': '2 things you can SMELL', 'example': 'Notice scents...'},
    {'emoji': '👅', 'title': '1 thing you can TASTE', 'example': 'Focus on taste...'},
  ];

  @override
  Widget build(BuildContext context) {
    final step = _steps[_currentStep];

    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingL),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: BrainByteTheme.surfaceLight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: BrainByteTheme.spacingL),

          Text(
            '5-4-3-2-1 Grounding',
            style: BrainByteTheme.headingSmall,
          ),
          const SizedBox(height: BrainByteTheme.spacingXL),

          // Current step
          Text(step['emoji']!, style: const TextStyle(fontSize: 64)),
          const SizedBox(height: BrainByteTheme.spacingM),
          Text(step['title']!, style: BrainByteTheme.headingMedium),
          Text(
            step['example']!,
            style: BrainByteTheme.bodyMedium.copyWith(
              color: BrainByteTheme.textSecondary,
            ),
          ),
          const SizedBox(height: BrainByteTheme.spacingXL),

          // Progress
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return Container(
                width: 12,
                height: 12,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index <= _currentStep
                      ? BrainByteTheme.primaryPurple
                      : BrainByteTheme.surfaceLight,
                ),
              );
            }),
          ),
          const SizedBox(height: BrainByteTheme.spacingL),

          // Next button
          PrimaryButton(
            text: _currentStep < 4 ? 'Next' : 'Done',
            onPressed: () {
              if (_currentStep < 4) {
                setState(() => _currentStep++);
              } else {
                Navigator.pop(context);
              }
            },
          ),
          const SizedBox(height: BrainByteTheme.spacingM),
        ],
      ),
    );
  }
}
