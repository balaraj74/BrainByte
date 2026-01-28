import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:brainbyte/core/config/theme_config.dart';

class BreathingExerciseScreen extends StatefulWidget {
  const BreathingExerciseScreen({super.key});

  @override
  State<BreathingExerciseScreen> createState() => _BreathingExerciseScreenState();
}

class _BreathingExerciseScreenState extends State<BreathingExerciseScreen>
    with TickerProviderStateMixin {
  late AnimationController _breathController;
  late AnimationController _pulseController;
  late Animation<double> _scaleAnimation;
  
  bool _isActive = false;
  int _currentPhase = 0; // 0: inhale, 1: hold, 2: exhale
  int _secondsRemaining = 4;
  int _cyclesCompleted = 0;
  Timer? _timer;
  
  // 4-7-8 breathing pattern
  final List<Map<String, dynamic>> _phases = [
    {'name': 'Breathe In', 'duration': 4, 'color': BrainByteTheme.accentTeal},
    {'name': 'Hold', 'duration': 7, 'color': BrainByteTheme.primaryPurple},
    {'name': 'Breathe Out', 'duration': 8, 'color': BrainByteTheme.accentBlue},
  ];

  @override
  void initState() {
    super.initState();
    _breathController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    
    _scaleAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _breathController, curve: Curves.easeInOut),
    );
  }

  void _startExercise() {
    setState(() {
      _isActive = true;
      _currentPhase = 0;
      _cyclesCompleted = 0;
      _secondsRemaining = _phases[0]['duration'];
    });
    _runPhase();
  }

  void _runPhase() {
    final phase = _phases[_currentPhase];
    _secondsRemaining = phase['duration'];
    
    // Animate based on phase
    if (_currentPhase == 0) {
      // Inhale - expand
      _breathController.duration = Duration(seconds: phase['duration']);
      _breathController.forward();
    } else if (_currentPhase == 2) {
      // Exhale - contract
      _breathController.duration = Duration(seconds: phase['duration']);
      _breathController.reverse();
    }
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      
      setState(() {
        _secondsRemaining--;
      });
      
      if (_secondsRemaining <= 0) {
        timer.cancel();
        _nextPhase();
      }
    });
  }

  void _nextPhase() {
    if (!_isActive) return;
    
    setState(() {
      _currentPhase++;
      if (_currentPhase >= _phases.length) {
        _currentPhase = 0;
        _cyclesCompleted++;
      }
    });
    
    _runPhase();
  }

  void _stopExercise() {
    _timer?.cancel();
    _breathController.stop();
    setState(() {
      _isActive = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _breathController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentPhase = _phases[_currentPhase];
    
    return Scaffold(
      backgroundColor: BrainByteTheme.backgroundDark,
      appBar: AppBar(
        title: const Text('4-7-8 Breathing'),
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              BrainByteTheme.backgroundDark,
              (currentPhase['color'] as Color).withOpacity(0.1),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: BrainByteTheme.spacingL),
              
              // Info card
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: BrainByteTheme.spacingL,
                ),
                child: Container(
                  padding: const EdgeInsets.all(BrainByteTheme.spacingM),
                  decoration: BoxDecoration(
                    color: BrainByteTheme.backgroundCard,
                    borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
                  ),
                  child: Row(
                    children: [
                      const Text('💡', style: TextStyle(fontSize: 24)),
                      const SizedBox(width: BrainByteTheme.spacingM),
                      Expanded(
                        child: Text(
                          'The 4-7-8 technique helps reduce anxiety and promotes relaxation.',
                          style: BrainByteTheme.bodySmall.copyWith(
                            color: BrainByteTheme.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const Spacer(),
              
              // Breathing circle
              AnimatedBuilder(
                animation: Listenable.merge([_breathController, _pulseController]),
                builder: (context, child) {
                  final scale = _isActive 
                      ? _scaleAnimation.value 
                      : 0.6 + (_pulseController.value * 0.1);
                  
                  return Transform.scale(
                    scale: scale,
                    child: Container(
                      width: 250,
                      height: 250,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            (currentPhase['color'] as Color).withOpacity(0.3),
                            (currentPhase['color'] as Color).withOpacity(0.1),
                            Colors.transparent,
                          ],
                        ),
                        border: Border.all(
                          color: currentPhase['color'] as Color,
                          width: 4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: (currentPhase['color'] as Color).withOpacity(0.4),
                            blurRadius: 40,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _isActive ? _secondsRemaining.toString() : '🫁',
                            style: TextStyle(
                              fontSize: _isActive ? 48 : 56,
                              fontWeight: FontWeight.bold,
                              color: currentPhase['color'] as Color,
                            ),
                          ),
                          if (_isActive) ...[
                            const SizedBox(height: 8),
                            Text(
                              currentPhase['name'],
                              style: BrainByteTheme.headingSmall.copyWith(
                                color: BrainByteTheme.textPrimary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
              
              const SizedBox(height: BrainByteTheme.spacingXL),
              
              // Cycle counter
              if (_isActive)
                Text(
                  'Cycles completed: $_cyclesCompleted',
                  style: BrainByteTheme.bodyMedium.copyWith(
                    color: BrainByteTheme.textSecondary,
                  ),
                ),
              
              const Spacer(),
              
              // Phase indicators
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: BrainByteTheme.spacingXL,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(_phases.length, (index) {
                    final phase = _phases[index];
                    final isActive = _currentPhase == index && _isActive;
                    
                    return Column(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isActive
                                ? (phase['color'] as Color).withOpacity(0.2)
                                : BrainByteTheme.surfaceLight,
                            border: Border.all(
                              color: isActive
                                  ? phase['color'] as Color
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '${phase['duration']}s',
                              style: BrainByteTheme.buttonText.copyWith(
                                color: isActive
                                    ? phase['color'] as Color
                                    : BrainByteTheme.textMuted,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          phase['name'],
                          style: BrainByteTheme.bodySmall.copyWith(
                            color: isActive
                                ? BrainByteTheme.textPrimary
                                : BrainByteTheme.textMuted,
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
              
              const SizedBox(height: BrainByteTheme.spacingXL),
              
              // Control button
              Padding(
                padding: const EdgeInsets.all(BrainByteTheme.spacingL),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isActive ? _stopExercise : _startExercise,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isActive
                          ? BrainByteTheme.riskCrisis
                          : BrainByteTheme.primaryPurple,
                    ),
                    child: Text(_isActive ? 'Stop' : 'Start Breathing'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
