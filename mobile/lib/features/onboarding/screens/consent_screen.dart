import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/widgets/primary_button.dart';

class ConsentScreen extends StatefulWidget {
  const ConsentScreen({super.key});

  @override
  State<ConsentScreen> createState() => _ConsentScreenState();
}

class _ConsentScreenState extends State<ConsentScreen> {
  bool _agreedToTerms = false;
  bool _agreedToPrivacy = false;
  bool _understandsDisclaimer = false;

  bool get _canContinue =>
      _agreedToTerms && _agreedToPrivacy && _understandsDisclaimer;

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
                  'Before we begin',
                  style: BrainByteTheme.headingLarge,
                ),
                const SizedBox(height: BrainByteTheme.spacingS),
                Text(
                  'Please read and agree to the following',
                  style: BrainByteTheme.bodyMedium.copyWith(
                    color: BrainByteTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: BrainByteTheme.spacingXL),

                // Important disclaimer
                Container(
                  padding: const EdgeInsets.all(BrainByteTheme.spacingM),
                  decoration: BoxDecoration(
                    color: BrainByteTheme.riskHigh.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(
                      BrainByteTheme.radiusMedium,
                    ),
                    border: Border.all(
                      color: BrainByteTheme.riskHigh.withOpacity(0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text('⚠️', style: TextStyle(fontSize: 20)),
                          const SizedBox(width: BrainByteTheme.spacingS),
                          Text(
                            'Important Disclaimer',
                            style: BrainByteTheme.buttonText.copyWith(
                              color: BrainByteTheme.riskHigh,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: BrainByteTheme.spacingS),
                      Text(
                        'BrainByte is NOT a substitute for professional mental health care. We do not diagnose, treat, or provide therapy. If you are in crisis, please contact emergency services or a helpline immediately.',
                        style: BrainByteTheme.bodySmall.copyWith(
                          color: BrainByteTheme.textSecondary,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: BrainByteTheme.spacingL),

                // Consent checkboxes
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildConsentItem(
                          title: 'Privacy & Data',
                          description:
                              'I understand that my data is encrypted, anonymous, and will not be shared. I can delete my data at any time.',
                          value: _agreedToPrivacy,
                          onChanged: (value) {
                            setState(() => _agreedToPrivacy = value ?? false);
                          },
                        ),
                        const SizedBox(height: BrainByteTheme.spacingM),
                        _buildConsentItem(
                          title: 'Terms of Use',
                          description:
                              'I agree to use BrainByte responsibly and understand it provides wellness support, not medical advice.',
                          value: _agreedToTerms,
                          onChanged: (value) {
                            setState(() => _agreedToTerms = value ?? false);
                          },
                        ),
                        const SizedBox(height: BrainByteTheme.spacingM),
                        _buildConsentItem(
                          title: 'I Understand',
                          description:
                              'I acknowledge that BrainByte does not replace professional help and I will seek appropriate care if needed.',
                          value: _understandsDisclaimer,
                          onChanged: (value) {
                            setState(
                                () => _understandsDisclaimer = value ?? false);
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                // What we protect info
                Container(
                  padding: const EdgeInsets.all(BrainByteTheme.spacingM),
                  decoration: BoxDecoration(
                    color: BrainByteTheme.backgroundCard,
                    borderRadius: BorderRadius.circular(
                      BrainByteTheme.radiusMedium,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '🔒 Your Privacy Matters',
                        style: BrainByteTheme.buttonText,
                      ),
                      const SizedBox(height: BrainByteTheme.spacingS),
                      _buildPrivacyPoint('No names or emails required'),
                      _buildPrivacyPoint('End-to-end encrypted conversations'),
                      _buildPrivacyPoint('Auto-delete sensitive data'),
                      _buildPrivacyPoint('We never sell your data'),
                    ],
                  ),
                ),
                const SizedBox(height: BrainByteTheme.spacingL),

                // Continue button
                PrimaryButton(
                  text: 'I Agree & Continue',
                  onPressed: _canContinue
                      ? () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppRoutes.home,
                            (route) => false,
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

  Widget _buildConsentItem({
    required String title,
    required String description,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        padding: const EdgeInsets.all(BrainByteTheme.spacingM),
        decoration: BoxDecoration(
          color: value
              ? BrainByteTheme.primaryPurple.withOpacity(0.1)
              : BrainByteTheme.backgroundCard,
          borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
          border: Border.all(
            color:
                value ? BrainByteTheme.primaryPurple : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Checkbox(
                value: value,
                onChanged: onChanged,
                fillColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return BrainByteTheme.primaryPurple;
                  }
                  return BrainByteTheme.surfaceLight;
                }),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(width: BrainByteTheme.spacingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: BrainByteTheme.buttonText,
                  ),
                  const SizedBox(height: BrainByteTheme.spacingXS),
                  Text(
                    description,
                    style: BrainByteTheme.bodySmall.copyWith(
                      color: BrainByteTheme.textSecondary,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrivacyPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: BrainByteTheme.spacingXS),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle,
            size: 16,
            color: BrainByteTheme.accentTeal,
          ),
          const SizedBox(width: BrainByteTheme.spacingS),
          Text(
            text,
            style: BrainByteTheme.bodySmall.copyWith(
              color: BrainByteTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
