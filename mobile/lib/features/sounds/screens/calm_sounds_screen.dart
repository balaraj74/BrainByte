import 'dart:async';
import 'package:flutter/material.dart';
import 'package:brainbyte/core/config/theme_config.dart';

class CalmSoundsScreen extends StatefulWidget {
  const CalmSoundsScreen({super.key});

  @override
  State<CalmSoundsScreen> createState() => _CalmSoundsScreenState();
}

class _CalmSoundsScreenState extends State<CalmSoundsScreen>
    with TickerProviderStateMixin {
  String? _playingSound;
  double _volume = 0.7;
  int? _timerMinutes;
  late AnimationController _waveController;
  
  final List<Map<String, dynamic>> _sounds = [
    {'id': 'rain', 'emoji': '🌧️', 'name': 'Rain', 'color': Color(0xFF448AFF)},
    {'id': 'ocean', 'emoji': '🌊', 'name': 'Ocean Waves', 'color': Color(0xFF00BFA5)},
    {'id': 'forest', 'emoji': '🌲', 'name': 'Forest', 'color': Color(0xFF4CAF50)},
    {'id': 'fire', 'emoji': '🔥', 'name': 'Fireplace', 'color': Color(0xFFFF8A65)},
    {'id': 'birds', 'emoji': '🐦', 'name': 'Birds', 'color': Color(0xFFFFD54F)},
    {'id': 'wind', 'emoji': '💨', 'name': 'Wind', 'color': Color(0xFFB0BEC5)},
    {'id': 'thunder', 'emoji': '⛈️', 'name': 'Thunderstorm', 'color': Color(0xFF7C4DFF)},
    {'id': 'creek', 'emoji': '🏞️', 'name': 'Creek', 'color': Color(0xFF26C6DA)},
    {'id': 'night', 'emoji': '🌙', 'name': 'Night Sounds', 'color': Color(0xFF3F51B5)},
  ];

  final List<int> _timerOptions = [5, 10, 15, 30, 60];

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calm Sounds'),
        actions: [
          if (_playingSound != null)
            IconButton(
              icon: const Icon(Icons.stop),
              onPressed: () => setState(() => _playingSound = null),
            ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: BrainByteTheme.calmGradient,
        ),
        child: Column(
          children: [
            // Now playing section
            if (_playingSound != null) _buildNowPlaying(),
            
            // Sound grid
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(BrainByteTheme.spacingL),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: BrainByteTheme.spacingM,
                  mainAxisSpacing: BrainByteTheme.spacingM,
                  childAspectRatio: 0.9,
                ),
                itemCount: _sounds.length,
                itemBuilder: (context, index) {
                  final sound = _sounds[index];
                  final isPlaying = _playingSound == sound['id'];
                  
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _playingSound = isPlaying ? null : sound['id'];
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: isPlaying
                            ? (sound['color'] as Color).withOpacity(0.3)
                            : BrainByteTheme.backgroundCard,
                        borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
                        border: Border.all(
                          color: isPlaying
                              ? sound['color'] as Color
                              : Colors.transparent,
                          width: 2,
                        ),
                        boxShadow: isPlaying ? [
                          BoxShadow(
                            color: (sound['color'] as Color).withOpacity(0.3),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ] : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              if (isPlaying)
                                AnimatedBuilder(
                                  animation: _waveController,
                                  builder: (context, child) {
                                    return Container(
                                      width: 60 + (_waveController.value * 20),
                                      height: 60 + (_waveController.value * 20),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: (sound['color'] as Color)
                                            .withOpacity(0.2 - (_waveController.value * 0.15)),
                                      ),
                                    );
                                  },
                                ),
                              Text(
                                sound['emoji'] as String,
                                style: const TextStyle(fontSize: 36),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            sound['name'] as String,
                            style: BrainByteTheme.bodySmall.copyWith(
                              color: isPlaying
                                  ? sound['color'] as Color
                                  : BrainByteTheme.textSecondary,
                              fontWeight: isPlaying ? FontWeight.w600 : null,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Volume and timer controls
            if (_playingSound != null) _buildControls(),
          ],
        ),
      ),
    );
  }

  Widget _buildNowPlaying() {
    final sound = _sounds.firstWhere((s) => s['id'] == _playingSound);
    
    return Container(
      margin: const EdgeInsets.all(BrainByteTheme.spacingL),
      padding: const EdgeInsets.all(BrainByteTheme.spacingL),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            (sound['color'] as Color).withOpacity(0.3),
            (sound['color'] as Color).withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(BrainByteTheme.radiusLarge),
      ),
      child: Row(
        children: [
          AnimatedBuilder(
            animation: _waveController,
            builder: (context, child) {
              return Transform.scale(
                scale: 1.0 + (_waveController.value * 0.1),
                child: Text(
                  sound['emoji'] as String,
                  style: const TextStyle(fontSize: 42),
                ),
              );
            },
          ),
          const SizedBox(width: BrainByteTheme.spacingL),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Now Playing', style: BrainByteTheme.bodySmall),
                Text(
                  sound['name'] as String,
                  style: BrainByteTheme.headingSmall.copyWith(
                    color: sound['color'] as Color,
                  ),
                ),
                if (_timerMinutes != null)
                  Text(
                    'Timer: $_timerMinutes min',
                    style: BrainByteTheme.bodySmall.copyWith(
                      color: BrainByteTheme.textMuted,
                    ),
                  ),
              ],
            ),
          ),
          // Animated playing indicator
          Row(
            children: List.generate(3, (index) {
              return AnimatedBuilder(
                animation: _waveController,
                builder: (context, child) {
                  final offset = index * 0.2;
                  final value = ((_waveController.value + offset) % 1.0);
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    width: 4,
                    height: 16 + (value * 16),
                    decoration: BoxDecoration(
                      color: sound['color'] as Color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Container(
      padding: const EdgeInsets.all(BrainByteTheme.spacingL),
      decoration: BoxDecoration(
        color: BrainByteTheme.backgroundCard,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(BrainByteTheme.radiusLarge),
        ),
      ),
      child: Column(
        children: [
          // Volume slider
          Row(
            children: [
              const Icon(Icons.volume_down, color: BrainByteTheme.textMuted),
              Expanded(
                child: Slider(
                  value: _volume,
                  onChanged: (value) => setState(() => _volume = value),
                  activeColor: BrainByteTheme.primaryPurple,
                  inactiveColor: BrainByteTheme.surfaceLight,
                ),
              ),
              const Icon(Icons.volume_up, color: BrainByteTheme.textMuted),
            ],
          ),
          const SizedBox(height: BrainByteTheme.spacingM),
          
          // Timer options
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text('Timer:', style: BrainByteTheme.bodySmall),
              ..._timerOptions.map((minutes) {
                final isSelected = _timerMinutes == minutes;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _timerMinutes = isSelected ? null : minutes;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? BrainByteTheme.primaryPurple
                          : BrainByteTheme.surfaceLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${minutes}m',
                      style: BrainByteTheme.bodySmall.copyWith(
                        color: isSelected
                            ? Colors.white
                            : BrainByteTheme.textSecondary,
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
