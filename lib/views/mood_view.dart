import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../utils/app_constants.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/mood/mood_dial.dart';
import '../widgets/primary_button.dart';

class MoodView extends StatefulWidget {
  const MoodView({super.key});

  @override
  State<MoodView> createState() => _MoodViewState();
}

class _MoodViewState extends State<MoodView> {
  static const int _activeNavIndex = 2;
  String _activeMoodLabel = 'Calm';
  double _angle = 55 * math.pi / 180;

  void _onNavTap(int index) {
    if (index == 3) {
      return;
    }
    if (index == 1) {
      Navigator.pushNamed(context, '/plan');
      return;
    }
    if (index != _activeNavIndex) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/home',
        (route) => false,
      );
    }
  }

  void _cycleMood() {
    double nextAngle;
    if (_activeMoodLabel == 'Calm') {
      nextAngle = 135 * math.pi / 180;
    } else if (_activeMoodLabel == 'Content') {
      nextAngle = 225 * math.pi / 180;
    } else if (_activeMoodLabel == 'Peaceful') {
      nextAngle = 305 * math.pi / 180;
    } else {
      nextAngle = 55 * math.pi / 180;
    }

    setState(() {
      _angle = nextAngle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topRight,
            radius: 1.5,
            colors: [
              Color(0xFF1A2A44),
              Color(0xFF050A14),
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.marginMobile,
                  vertical: AppSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mood',
                      style: AppTypography.displayLg.copyWith(
                        fontWeight: FontWeight.w300,
                        fontSize: 40,
                      ),
                    ),
                    const SizedBox(height: 32.0),
                    Text(
                      'Start your day',
                      style: AppTypography.bodyLg.copyWith(
                        color: AppColors.outline,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      'How are you feeling at the\nmoment?',
                      style: AppTypography.headlineMd.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MoodDial(
                        angle: _angle,
                        onAngleChanged: (newAngle) {
                          setState(() {
                            _angle = newAngle;
                          });
                        },
                        onMoodChanged: (state) {
                          if (_activeMoodLabel != state.label) {
                            setState(() {
                              _activeMoodLabel = state.label;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 48.0),
                      Text(
                        _activeMoodLabel,
                        style: AppTypography.headlineLg.copyWith(
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.marginMobile,
                  vertical: AppSpacing.lg,
                ),
                child: PrimaryButton(
                  label: 'Continue',
                  onTap: _cycleMood,
                ),
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _activeNavIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
