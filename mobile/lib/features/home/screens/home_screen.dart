import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/widgets/primary_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: BrainByteTheme.calmGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(BrainByteTheme.spacingL),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _getGreeting(),
                          style: BrainByteTheme.bodyMedium.copyWith(
                            color: BrainByteTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: BrainByteTheme.spacingXS),
                        Text(
                          'How are you today?',
                          style: BrainByteTheme.headingMedium,
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: BrainByteTheme.primaryGradient,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text('🧠', style: TextStyle(fontSize: 24)),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: BrainByteTheme.spacingXL),

                // Quick check-in card
                _buildCheckInCard(),
                const SizedBox(height: BrainByteTheme.spacingL),

                // Mood quick log
                _buildMoodQuickLog(),
                const SizedBox(height: BrainByteTheme.spacingL),

                // Today's insights
                Text(
                  'Your Well-being',
                  style: BrainByteTheme.headingSmall,
                ),
                const SizedBox(height: BrainByteTheme.spacingM),
                _buildWellbeingCard(),
                const SizedBox(height: BrainByteTheme.spacingL),

                // Quick actions
                Text(
                  'Quick Actions',
                  style: BrainByteTheme.headingSmall,
                ),
                const SizedBox(height: BrainByteTheme.spacingM),
                _buildQuickActions(),
                const SizedBox(height: BrainByteTheme.spacingL),

                // Coping toolkit preview
                _buildToolkitPreview(),
                const SizedBox(height: BrainByteTheme.spacingXL),

                // Crisis button (always visible)
                _buildCrisisHelp(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning 🌅';
    if (hour < 17) return 'Good afternoon ☀️';
    if (hour < 21) return 'Good evening 🌅';
    return 'Good night 🌙';
  }

  Widget _buildCheckInCard() {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingL),
      decoration: BoxDecoration(
        gradient: BrainByteTheme.primaryGradient,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusXLarge),
        boxShadow: BrainByteTheme.glowShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('💬', style: TextStyle(fontSize: 32)),
              const SizedBox(width: BrainByteTheme.spacingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily Check-in',
                      style: BrainByteTheme.headingSmall.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Chat with your AI companion',
                      style: BrainByteTheme.bodySmall.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: BrainByteTheme.spacingM),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.checkIn),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: BrainByteTheme.primaryPurple,
              ),
              child: const Text('Start Check-in'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoodQuickLog() {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingM),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Mood Log',
            style: BrainByteTheme.buttonText,
          ),
          const SizedBox(height: BrainByteTheme.spacingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMoodButton('😊', 'Great', BrainByteTheme.moodExcellent),
              _buildMoodButton('🙂', 'Good', BrainByteTheme.moodGood),
              _buildMoodButton('😐', 'Okay', BrainByteTheme.moodOkay),
              _buildMoodButton('😔', 'Low', BrainByteTheme.moodLow),
              _buildMoodButton('😢', 'Tough', BrainByteTheme.moodBad),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMoodButton(String emoji, String label, Color color) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.moodLog),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
            ),
            child: Center(
              child: Text(emoji, style: const TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(height: BrainByteTheme.spacingXS),
          Text(
            label,
            style: BrainByteTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildWellbeingCard() {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingM),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: BrainByteTheme.accentGradient,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    '72',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: BrainByteTheme.spacingM),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Well-Being Score',
                      style: BrainByteTheme.buttonText,
                    ),
                    Text(
                      'You\'re doing well! Keep it up',
                      style: BrainByteTheme.bodySmall.copyWith(
                        color: BrainByteTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.trending_up,
                color: BrainByteTheme.moodGood,
              ),
            ],
          ),
          const SizedBox(height: BrainByteTheme.spacingM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildScoreItem('Mood', '7.2', BrainByteTheme.moodGood),
              _buildScoreItem('Sleep', '6.5', BrainByteTheme.moodOkay),
              _buildScoreItem('Stress', 'Low', BrainByteTheme.moodGood),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScoreItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: BrainByteTheme.headingSmall.copyWith(
            color: color,
          ),
        ),
        Text(
          label,
          style: BrainByteTheme.bodySmall.copyWith(
            color: BrainByteTheme.textMuted,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: _buildActionCard(
            '🫁',
            'Breathing',
            'Quick calm',
            () => Navigator.pushNamed(context, AppRoutes.breathing),
          ),
        ),
        const SizedBox(width: BrainByteTheme.spacingM),
        Expanded(
          child: _buildActionCard(
            '📝',
            'Journal',
            'Write thoughts',
            () => Navigator.pushNamed(context, AppRoutes.journal),
          ),
        ),
        const SizedBox(width: BrainByteTheme.spacingM),
        Expanded(
          child: _buildActionCard(
            '📊',
            'History',
            'View trends',
            () => Navigator.pushNamed(context, AppRoutes.moodHistory),
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard(
    String emoji,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(BrainByteTheme.spacingM),
        decoration: BoxDecoration(
          color: BrainByteTheme.backgroundCard,
          borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: BrainByteTheme.spacingS),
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
    );
  }

  Widget _buildToolkitPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('More Features', style: BrainByteTheme.headingSmall),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.toolkit),
              child: const Text('See All'),
            ),
          ],
        ),
        const SizedBox(height: BrainByteTheme.spacingM),
        Row(
          children: [
            Expanded(
              child: _buildFeatureCard(
                '🏆',
                'Achievements',
                'Streaks & badges',
                BrainByteTheme.accentTeal,
                () => Navigator.pushNamed(context, AppRoutes.achievements),
              ),
            ),
            const SizedBox(width: BrainByteTheme.spacingM),
            Expanded(
              child: _buildFeatureCard(
                '🎵',
                'Calm Sounds',
                'Relaxing audio',
                BrainByteTheme.accentBlue,
                () => Navigator.pushNamed(context, AppRoutes.calmSounds),
              ),
            ),
          ],
        ),
        const SizedBox(height: BrainByteTheme.spacingM),
        Row(
          children: [
            Expanded(
              child: _buildFeatureCard(
                '📚',
                'Academic',
                'Exam stress help',
                BrainByteTheme.primaryPurpleLight,
                () => Navigator.pushNamed(context, AppRoutes.academicStress),
              ),
            ),
            const SizedBox(width: BrainByteTheme.spacingM),
            Expanded(
              child: _buildFeatureCard(
                '🧰',
                'Toolkit',
                'All coping tools',
                BrainByteTheme.moodOkay,
                () => Navigator.pushNamed(context, AppRoutes.toolkit),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFeatureCard(
    String emoji,
    String title,
    String subtitle,
    Color accentColor,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(BrainByteTheme.spacingM),
        decoration: BoxDecoration(
          color: BrainByteTheme.backgroundCard,
          borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
          border: Border.all(
            color: accentColor.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 22)),
              ),
            ),
            const SizedBox(width: BrainByteTheme.spacingS),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: BrainByteTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: BrainByteTheme.textPrimary,
                  )),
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
      ),
    );
  }

  Widget _buildCrisisHelp() {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.helplines),
      child: Container(
        padding: const EdgeInsets.all(BrainByteTheme.spacingM),
        decoration: BoxDecoration(
          color: BrainByteTheme.riskHigh.withOpacity(0.1),
          borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
          border: Border.all(
            color: BrainByteTheme.riskHigh.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            const Text('🆘', style: TextStyle(fontSize: 24)),
            const SizedBox(width: BrainByteTheme.spacingM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Need immediate help?',
                    style: BrainByteTheme.buttonText,
                  ),
                  Text(
                    'Access helplines & resources',
                    style: BrainByteTheme.bodySmall.copyWith(
                      color: BrainByteTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: BrainByteTheme.textMuted,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
          switch (index) {
            case 1:
              Navigator.pushNamed(context, AppRoutes.checkIn);
              break;
            case 2:
              Navigator.pushNamed(context, AppRoutes.toolkit);
              break;
            case 3:
              Navigator.pushNamed(context, AppRoutes.moodHistory);
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: 'Check-in',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.self_improvement_outlined),
            activeIcon: Icon(Icons.self_improvement),
            label: 'Toolkit',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insights_outlined),
            activeIcon: Icon(Icons.insights),
            label: 'Insights',
          ),
        ],
      ),
    );
  }
}
