import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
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
              // Profile card
              _buildProfileCard(),
              const SizedBox(height: BrainByteTheme.spacingL),

              // Preferences
              Text('Preferences', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildSettingsSection([
                _buildSettingTile(
                  icon: Icons.notifications,
                  title: 'Notifications',
                  subtitle: 'Daily reminders',
                  trailing: Switch(
                    value: true,
                    onChanged: (value) {},
                    activeColor: BrainByteTheme.primaryPurple,
                  ),
                ),
                _buildSettingTile(
                  icon: Icons.language,
                  title: 'Language',
                  subtitle: 'English',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                ),
                _buildSettingTile(
                  icon: Icons.access_time,
                  title: 'Check-in Reminder',
                  subtitle: 'Daily at 9:00 AM',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                ),
              ]),
              const SizedBox(height: BrainByteTheme.spacingL),

              // Privacy
              Text('Privacy & Data', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildSettingsSection([
                _buildSettingTile(
                  icon: Icons.delete_outline,
                  title: 'Delete All Data',
                  subtitle: 'Permanently remove all your data',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  isDestructive: true,
                ),
                _buildSettingTile(
                  icon: Icons.download,
                  title: 'Export My Data',
                  subtitle: 'Download your data',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                ),
                _buildSettingTile(
                  icon: Icons.privacy_tip,
                  title: 'Privacy Policy',
                  subtitle: 'Read our privacy policy',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                ),
              ]),
              const SizedBox(height: BrainByteTheme.spacingL),

              // About
              Text('About', style: BrainByteTheme.headingSmall),
              const SizedBox(height: BrainByteTheme.spacingM),
              _buildSettingsSection([
                _buildSettingTile(
                  icon: Icons.info_outline,
                  title: 'About BrainByte',
                  subtitle: 'Version 1.0.0',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                ),
                _buildSettingTile(
                  icon: Icons.feedback,
                  title: 'Send Feedback',
                  subtitle: 'Help us improve',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                ),
              ]),
              const SizedBox(height: BrainByteTheme.spacingXL),

              // Disclaimer
              Container(
                padding: const EdgeInsets.all(BrainByteTheme.spacingM),
                decoration: BoxDecoration(
                  color: BrainByteTheme.backgroundCard,
                  borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 16,
                          color: BrainByteTheme.textMuted,
                        ),
                        const SizedBox(width: BrainByteTheme.spacingS),
                        Text(
                          'Disclaimer',
                          style: BrainByteTheme.bodySmall.copyWith(
                            color: BrainByteTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: BrainByteTheme.spacingS),
                    Text(
                      'BrainByte is not a substitute for professional mental health care. If you are in crisis, please contact emergency services.',
                      style: BrainByteTheme.bodySmall.copyWith(
                        color: BrainByteTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingL),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              gradient: BrainByteTheme.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text('🧠', style: TextStyle(fontSize: 32)),
            ),
          ),
          const SizedBox(width: BrainByteTheme.spacingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Anonymous User',
                  style: BrainByteTheme.headingSmall,
                ),
                Text(
                  'Age group: 18-21',
                  style: BrainByteTheme.bodySmall.copyWith(
                    color: BrainByteTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: BrainByteTheme.spacingXS),
                Row(
                  children: [
                    Icon(
                      Icons.verified,
                      size: 14,
                      color: BrainByteTheme.accentTeal,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '100% Private',
                      style: BrainByteTheme.bodySmall.copyWith(
                        color: BrainByteTheme.accentTeal,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive
            ? BrainByteTheme.riskCrisis
            : BrainByteTheme.textSecondary,
      ),
      title: Text(
        title,
        style: BrainByteTheme.bodyMedium.copyWith(
          color: isDestructive
              ? BrainByteTheme.riskCrisis
              : BrainByteTheme.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: BrainByteTheme.bodySmall.copyWith(
          color: BrainByteTheme.textMuted,
        ),
      ),
      trailing: trailing,
    );
  }
}
