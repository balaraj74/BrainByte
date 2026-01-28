import 'package:flutter/material.dart';
import '../../../core/config/app_config.dart';
import '../../../core/config/theme_config.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/widgets/primary_button.dart';

class AgeSelectionScreen extends StatefulWidget {
  const AgeSelectionScreen({super.key});

  @override
  State<AgeSelectionScreen> createState() => _AgeSelectionScreenState();
}

class _AgeSelectionScreenState extends State<AgeSelectionScreen> {
  String? _selectedAgeGroup;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: BrainByteTheme.calmGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(BrainByteTheme.spacingL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios),
                  color: BrainByteTheme.textPrimary,
                ),
                const SizedBox(height: BrainByteTheme.spacingL),

                // Title
                Text(
                  'How old are you?',
                  style: BrainByteTheme.headingLarge,
                ),
                const SizedBox(height: BrainByteTheme.spacingS),
                Text(
                  'This helps us personalize your experience',
                  style: BrainByteTheme.bodyMedium.copyWith(
                    color: BrainByteTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: BrainByteTheme.spacingXL),

                // Age group options
                Expanded(
                  child: ListView.separated(
                    itemCount: AppConfig.ageGroups.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: BrainByteTheme.spacingM),
                    itemBuilder: (context, index) {
                      final ageGroup = AppConfig.ageGroups[index];
                      final isSelected = _selectedAgeGroup == ageGroup['id'];

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedAgeGroup = ageGroup['id'];
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(BrainByteTheme.spacingL),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? BrainByteTheme.primaryPurple.withOpacity(0.15)
                                : BrainByteTheme.backgroundCard,
                            borderRadius: BorderRadius.circular(
                              BrainByteTheme.radiusLarge,
                            ),
                            border: Border.all(
                              color: isSelected
                                  ? BrainByteTheme.primaryPurple
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              // Age icon
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? BrainByteTheme.primaryPurple
                                      : BrainByteTheme.surfaceLight,
                                  borderRadius: BorderRadius.circular(
                                    BrainByteTheme.radiusMedium,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    _getAgeEmoji(ageGroup['id']),
                                    style: const TextStyle(fontSize: 24),
                                  ),
                                ),
                              ),
                              const SizedBox(width: BrainByteTheme.spacingM),

                              // Age label
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      ageGroup['label'],
                                      style: BrainByteTheme.headingSmall,
                                    ),
                                    if (ageGroup['isMinor'] == true)
                                      Text(
                                        'Minor - Guardian consent applies',
                                        style: BrainByteTheme.bodySmall.copyWith(
                                          color: BrainByteTheme.textMuted,
                                        ),
                                      ),
                                  ],
                                ),
                              ),

                              // Checkmark
                              if (isSelected)
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: BrainByteTheme.primaryPurple,
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Info box
                Container(
                  padding: const EdgeInsets.all(BrainByteTheme.spacingM),
                  decoration: BoxDecoration(
                    color: BrainByteTheme.accentTeal.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(
                      BrainByteTheme.radiusMedium,
                    ),
                    border: Border.all(
                      color: BrainByteTheme.accentTeal.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: BrainByteTheme.accentTeal,
                        size: 20,
                      ),
                      const SizedBox(width: BrainByteTheme.spacingS),
                      Expanded(
                        child: Text(
                          'We don\'t ask for your exact age or date of birth. This is just to personalize content.',
                          style: BrainByteTheme.bodySmall.copyWith(
                            color: BrainByteTheme.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: BrainByteTheme.spacingL),

                // Continue button
                PrimaryButton(
                  text: 'Continue',
                  onPressed: _selectedAgeGroup != null
                      ? () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.consent,
                            arguments: {'ageGroup': _selectedAgeGroup},
                          );
                        }
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getAgeEmoji(String id) {
    switch (id) {
      case '13-17':
        return '🎒';
      case '18-21':
        return '🎓';
      case '22-25':
        return '💼';
      default:
        return '👤';
    }
  }
}
