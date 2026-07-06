import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../utils/app_constants.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/nav_icon_button.dart';
import '../widgets/home/calendar_bottom_sheet.dart';
import '../widgets/home/date_picker_strip.dart';
import '../widgets/home/workout_card.dart';
import '../widgets/home/insights_grid.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _navIndex = 0;
  late DateTime _selectedDate;
  late DateTime _today;
  late List<DayData> _weekDays;
  late int _activeDayIndex;

  @override
  void initState() {
    super.initState();
    _today        = DateTime.now();
    _selectedDate = _today;
    _refreshWeekStrip(_today);
  }

  void _refreshWeekStrip(DateTime date) {
    _weekDays       = _buildWeekOf(date);
    _activeDayIndex = _indexOf(date, _weekDays);
  }

  static List<DayData> _buildWeekOf(DateTime date) {
    final monday = date.subtract(Duration(days: date.weekday - 1));
    const labels = ['M', 'TU', 'W', 'TH', 'F', 'SA', 'SU'];
    final now    = DateTime.now();

    return List.generate(7, (i) {
      final d = monday.add(Duration(days: i));
      return DayData(
        label:    labels[i],
        dayNumber: d.day,
        date:     d,
        hasEvent: _isSameDay(d, now),
      );
    });
  }

  static int _indexOf(DateTime date, List<DayData> days) {
    final idx = days.indexWhere((d) => _isSameDay(d.date, date));
    return idx == -1 ? 0 : idx;
  }

  static bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String get _weekLabel {
    final w = ((_selectedDate.day - 1) ~/ 7) + 1;
    return 'WEEK $w/4';
  }

  String get _headerLabel {
    if (_isSameDay(_selectedDate, _today)) {
      return 'Today, ${DateFormat('d MMM yyyy').format(_selectedDate)}';
    }
    return DateFormat('d MMM yyyy').format(_selectedDate);
  }

  String get _workoutDate => DateFormat('d MMMM').format(_selectedDate);

  Future<void> _openCalendar() async {
    await CalendarBottomSheet.show(
      context,
      selected: _selectedDate,
      onDateSelected: (picked) {
        setState(() {
          _selectedDate = picked;
          _refreshWeekStrip(picked);
        });
      },
    );
  }

  void _onNavTap(int index) {
    if (index == 3) {
      return;
    }
    if (index == 1) {
      Navigator.pushNamed(context, '/plan');
    } else if (index == 2) {
      Navigator.pushNamed(context, '/mood');
    } else {
      setState(() => _navIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      body: Stack(
        children: [
          _buildBgGlow(),
          SafeArea(
            bottom: false,
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(child: _buildTopNav()),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.marginMobile,
                    ),
                    child: _buildHeader(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.marginMobile,
                    ),
                    child: _buildWorkoutSection(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.marginMobile,
                    ),
                    child: _buildInsightsSection(),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 120)),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _navIndex,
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

  Widget _buildTopNav() {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.marginMobile,
      ),
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          NavIconButton(
            icon: Icons.notifications_outlined,
            onTap: () {},
          ),
          GestureDetector(
            onTap: _openCalendar,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius: AppSpacing.borderRadiusFull,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 13,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    _weekLabel,
                    style: AppTypography.labelCaps.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 3),
                  Icon(
                    Icons.expand_more_rounded,
                    size: 15,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),
          ),
          NavIconButton(
            icon: Icons.settings_outlined,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.xs),
        GestureDetector(
          onTap: _openCalendar,
          child: Text(
            _headerLabel,
            style: AppTypography.headlineMd,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        DatePickerStrip(
          days: _weekDays,
          activeIndex: _activeDayIndex,
          onDayTapped: (i) {
            setState(() {
              _selectedDate   = _weekDays[i].date;
              _activeDayIndex = i;
            });
          },
        ),
        const SizedBox(height: AppSpacing.md),
      ],
    );
  }

  Widget _buildWorkoutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Workouts', style: AppTypography.headlineMd),
            Row(
              children: [
                Icon(Icons.light_mode_outlined, size: 16, color: AppColors.outline),
                const SizedBox(width: 4),
                Text(
                  '9°',
                  style: AppTypography.labelCaps.copyWith(color: AppColors.outline),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        WorkoutCard(
          date:     _workoutDate,
          title:    'Upper Body',
          duration: '25m – 30m',
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Opening Upper Body workout…', style: AppTypography.bodyMd),
                backgroundColor: AppColors.surfaceContainer,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: AppSpacing.borderRadiusLg,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
      ],
    );
  }

  Widget _buildInsightsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('My Insights', style: AppTypography.headlineMd),
        const SizedBox(height: AppSpacing.sm),
        const InsightsGrid(
          caloriesConsumed:  550,
          caloriesTotal:     2500,
          weight:            75.0,
          weightTrend:       1.6,
          hydrationLoggedMl: 0,
          hydrationTargetMl: 2000,
        ),
      ],
    );
  }
}
