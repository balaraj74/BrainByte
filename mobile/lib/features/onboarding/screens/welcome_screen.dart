import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';
import '../../../core/router/app_router.dart';
import '../../../shared/widgets/primary_button.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<WelcomeSlide> _slides = [
    WelcomeSlide(
      icon: '🌟',
      title: 'Hey there!',
      subtitle: 'Welcome to BrainByte',
      description:
          'A safe space to check in with yourself, understand your feelings, and find support when you need it.',
    ),
    WelcomeSlide(
      icon: '🤖',
      title: 'AI-Powered Support',
      subtitle: 'Personalized for you',
      description:
          'Our AI companion listens without judgment, helps you track your mood, and suggests helpful coping tools.',
    ),
    WelcomeSlide(
      icon: '🔒',
      title: '100% Private',
      subtitle: 'Your data, your control',
      description:
          'Anonymous by design. No names, no emails required. Your conversations are encrypted and never shared.',
    ),
    WelcomeSlide(
      icon: '🤝',
      title: 'Not a Replacement',
      subtitle: 'A bridge to help',
      description:
          'BrainByte does not diagnose or treat. We\'re here to support you and connect you with professional help when needed.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: BrainByteTheme.calmGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Skip button
              Padding(
                padding: const EdgeInsets.all(BrainByteTheme.spacingM),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (_currentPage < _slides.length - 1)
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.ageSelection,
                          );
                        },
                        child: Text(
                          'Skip',
                          style: BrainByteTheme.bodyMedium.copyWith(
                            color: BrainByteTheme.textMuted,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Page view
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _slides.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return _buildSlide(_slides[index]);
                  },
                ),
              ),

              // Page indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _slides.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(
                      horizontal: BrainByteTheme.spacingXS,
                    ),
                    width: _currentPage == index ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? BrainByteTheme.primaryPurple
                          : BrainByteTheme.surfaceLight,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),

              // Bottom buttons
              Padding(
                padding: const EdgeInsets.all(BrainByteTheme.spacingL),
                child: _currentPage == _slides.length - 1
                    ? PrimaryButton(
                        text: 'Get Started',
                        onPressed: () {
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.ageSelection,
                          );
                        },
                      )
                    : PrimaryButton(
                        text: 'Next',
                        onPressed: () {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSlide(WelcomeSlide slide) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: BrainByteTheme.spacingXL,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon with glow
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: BrainByteTheme.backgroundCard,
              boxShadow: BrainByteTheme.glowShadow,
            ),
            child: Center(
              child: Text(
                slide.icon,
                style: const TextStyle(fontSize: 56),
              ),
            ),
          ),
          const SizedBox(height: BrainByteTheme.spacingXL),

          // Title
          Text(
            slide.title,
            style: BrainByteTheme.headingLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: BrainByteTheme.spacingS),

          // Subtitle
          Text(
            slide.subtitle,
            style: BrainByteTheme.headingSmall.copyWith(
              color: BrainByteTheme.primaryPurpleLight,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: BrainByteTheme.spacingL),

          // Description
          Text(
            slide.description,
            style: BrainByteTheme.bodyMedium.copyWith(
              color: BrainByteTheme.textSecondary,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class WelcomeSlide {
  final String icon;
  final String title;
  final String subtitle;
  final String description;

  WelcomeSlide({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
  });
}
