import 'package:flutter/material.dart';
import '../../../core/config/app_config.dart';
import '../../../core/config/theme_config.dart';
import '../../../shared/widgets/primary_button.dart';

class HelplinesScreen extends StatelessWidget {
  const HelplinesScreen({super.key});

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
                // Header
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                      color: BrainByteTheme.textPrimary,
                    ),
                    const Expanded(
                      child: Text(
                        'Get Help Now',
                        style: BrainByteTheme.headingMedium,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
                const SizedBox(height: BrainByteTheme.spacingL),

                // Emergency message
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
                      const Text('💙', style: TextStyle(fontSize: 32)),
                      const SizedBox(width: BrainByteTheme.spacingM),
                      Expanded(
                        child: Text(
                          'You are not alone. Help is available.\nReaching out takes courage.',
                          style: BrainByteTheme.bodyMedium.copyWith(
                            color: BrainByteTheme.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: BrainByteTheme.spacingL),

                // Helplines list
                Text(
                  'Helplines',
                  style: BrainByteTheme.headingSmall,
                ),
                const SizedBox(height: BrainByteTheme.spacingM),

                Expanded(
                  child: ListView.separated(
                    itemCount: AppConfig.helplines.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: BrainByteTheme.spacingM),
                    itemBuilder: (context, index) {
                      final helpline = AppConfig.helplines[index];
                      return _buildHelplineCard(context, helpline);
                    },
                  ),
                ),

                // Additional resources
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
                        'Other Options',
                        style: BrainByteTheme.buttonText,
                      ),
                      const SizedBox(height: BrainByteTheme.spacingS),
                      _buildOptionTile(
                        icon: Icons.person,
                        title: 'Talk to a trusted adult',
                        subtitle: 'Parent, teacher, or counselor',
                      ),
                      _buildOptionTile(
                        icon: Icons.local_hospital,
                        title: 'Visit nearest hospital',
                        subtitle: 'If you need immediate care',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHelplineCard(BuildContext context, Map<String, String> helpline) {
    final isEmergency = helpline['name'] == 'Emergency';

    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingM),
      decoration: BoxDecoration(
        color: isEmergency
            ? BrainByteTheme.riskCrisis.withOpacity(0.15)
            : BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
        border: isEmergency
            ? Border.all(color: BrainByteTheme.riskCrisis.withOpacity(0.5))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isEmergency
                  ? BrainByteTheme.riskCrisis
                  : BrainByteTheme.primaryPurple,
              borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
            ),
            child: Icon(
              isEmergency ? Icons.warning : Icons.phone,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: BrainByteTheme.spacingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  helpline['name']!,
                  style: BrainByteTheme.buttonText,
                ),
                Text(
                  helpline['description'] ?? '',
                  style: BrainByteTheme.bodySmall.copyWith(
                    color: BrainByteTheme.textSecondary,
                  ),
                ),
                Text(
                  helpline['hours'] ?? '',
                  style: BrainByteTheme.bodySmall.copyWith(
                    color: BrainByteTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {
              // TODO: Launch phone call
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Calling ${helpline['phone']}...'),
                ),
              );
            },
            icon: const Icon(Icons.call, size: 18),
            label: Text(helpline['phone']!),
            style: ElevatedButton.styleFrom(
              backgroundColor: isEmergency
                  ? BrainByteTheme.riskCrisis
                  : BrainByteTheme.primaryPurple,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: BrainByteTheme.spacingS),
      child: Row(
        children: [
          Icon(icon, color: BrainByteTheme.textMuted, size: 20),
          const SizedBox(width: BrainByteTheme.spacingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: BrainByteTheme.bodyMedium),
                Text(
                  subtitle,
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
}
