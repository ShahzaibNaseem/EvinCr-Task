import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/workout_model.dart';
import '../utils/app_constants.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/plan/week_header_card.dart';
import '../widgets/plan/workout_day_row.dart';

class PlanView extends StatefulWidget {
  const PlanView({super.key});

  @override
  State<PlanView> createState() => _PlanViewState();
}

class _PlanViewState extends State<PlanView> {
  static const int _activeNavIndex = 1;
  late DateTime _today;

  late DateTime _currentMonday;
  late List<DateTime> _currentWeekDays;
  late String _currentWeekRange;

  late DateTime _nextMonday;
  late List<DateTime> _nextWeekDays;
  late String _nextWeekRange;

  late WorkoutModel _armsWorkout;
  late WorkoutModel _legsWorkout;

  @override
  void initState() {
    super.initState();
    _today = DateTime.now();
    _calculateWeeks();
    _initWorkouts();
  }

  void _calculateWeeks() {
    _currentMonday = _today.subtract(Duration(days: _today.weekday - 1));
    _currentWeekDays = List.generate(7, (i) => _currentMonday.add(Duration(days: i)));
    _currentWeekRange = _formatDateRange(_currentWeekDays.first, _currentWeekDays.last);

    _nextMonday = _currentMonday.add(const Duration(days: 7));
    _nextWeekDays = List.generate(7, (i) => _nextMonday.add(Duration(days: i)));
    _nextWeekRange = _formatDateRange(_nextWeekDays.first, _nextWeekDays.last);
  }

  void _initWorkouts() {
    _armsWorkout = const WorkoutModel(
      title: 'Arm Blaster',
      type: 'Arms Workout',
      duration: '25m - 30m',
      themeColor: Color(0xFF10B981),
      backgroundColor: Color(0x1510B981),
      icon: Icons.fitness_center_rounded,
    );

    _legsWorkout = const WorkoutModel(
      title: 'Leg Day Blitz',
      type: 'Leg Workout',
      duration: '25m - 30m',
      themeColor: Color(0xFF6366F1),
      backgroundColor: Color(0x156366F1),
      icon: Icons.bolt_rounded,
    );
  }

  String _formatDateRange(DateTime start, DateTime end) {
    final startMonth = DateFormat('MMMM').format(start);
    final endMonth = DateFormat('MMMM').format(end);

    if (startMonth == endMonth) {
      return '$startMonth ${start.day}-${end.day}';
    } else {
      return '$startMonth ${start.day} - $endMonth ${end.day}';
    }
  }

  void _onNavTap(int index) {
    if (index == 3) {
      return;
    }
    if (index == 2) {
      Navigator.pushNamed(context, '/mood');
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

  @override
  Widget build(BuildContext context) {
    final int currentWeekNum = ((_today.day - 1) ~/ 7) + 1;
    final int nextWeekNum = currentWeekNum == 8 ? 1 : currentWeekNum + 1;

    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      body: Stack(
        children: [
          _buildBgGlow(),
          SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(context),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        WeekHeaderCard(
                          weekTitle: 'Week $currentWeekNum/8',
                          totalDuration: 'Total: 60min',
                          dateRange: _currentWeekRange,
                          borderTopColor: AppColors.primaryContainer,
                        ),
                        ...List.generate(7, (index) {
                          final date = _currentWeekDays[index];
                          final dayName = _getDayName(date.weekday);
                          final dayNumber = date.day.toString();

                          WorkoutModel? dayWorkout;
                          if (date.weekday == DateTime.monday) {
                            dayWorkout = _armsWorkout;
                          } else if (date.weekday == DateTime.thursday) {
                            dayWorkout = _legsWorkout;
                          }

                          return WorkoutDayRow(
                            dayName: dayName,
                            dayNumber: dayNumber,
                            workout: dayWorkout,
                          );
                        }),
                        const SizedBox(height: 12.0),
                        WeekHeaderCard(
                          weekTitle: 'Week $nextWeekNum',
                          totalDuration: 'Total: 60min',
                          dateRange: _nextWeekRange,
                          borderTopColor: const Color(0xFF45DFC1),
                        ),
                        const SizedBox(height: 96.0),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _activeNavIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildBgGlow() {
    return Positioned.fill(
      child: IgnorePointer(
        child: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topCenter,
              radius: 1.2,
              colors: [
                AppColors.primaryContainer.withValues(alpha: 0.05),
                Colors.transparent,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.marginMobile,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Training Calendar',
            style: AppTypography.headlineLg.copyWith(
              fontWeight: FontWeight.w400,
            ),
          ),
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Training Calendar saved successfully!',
                    style: AppTypography.bodyMd,
                  ),
                  backgroundColor: AppColors.surfaceContainer,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: AppSpacing.borderRadiusLg,
                  ),
                ),
              );
            },
            child: Text(
              'Save',
              style: AppTypography.button.copyWith(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getDayName(int weekday) {
    switch (weekday) {
      case DateTime.monday:
        return 'Mon';
      case DateTime.tuesday:
        return 'Tue';
      case DateTime.wednesday:
        return 'Wed';
      case DateTime.thursday:
        return 'Thu';
      case DateTime.friday:
        return 'Fri';
      case DateTime.saturday:
        return 'Sat';
      case DateTime.sunday:
        return 'Sun';
      default:
        return '';
    }
  }
}
