import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../utils/app_constants.dart';

class CalendarBottomSheet extends StatefulWidget {
  final DateTime initialDate;
  final ValueChanged<DateTime> onDateSelected;

  const CalendarBottomSheet({
    super.key,
    required this.initialDate,
    required this.onDateSelected,
  });

  static Future<DateTime?> show(
    BuildContext context, {
    required DateTime selected,
    required ValueChanged<DateTime> onDateSelected,
  }) {
    return showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CalendarBottomSheet(
        initialDate: selected,
        onDateSelected: onDateSelected,
      ),
    );
  }

  @override
  State<CalendarBottomSheet> createState() => _CalendarBottomSheetState();
}

class _CalendarBottomSheetState extends State<CalendarBottomSheet> {
  late DateTime _viewMonth;
  late DateTime _selected;
  late DateTime _today;

  @override
  void initState() {
    super.initState();
    _today     = DateTime.now();
    _selected  = widget.initialDate;
    _viewMonth = DateTime(_selected.year, _selected.month);
  }

  void _prevMonth() =>
      setState(() => _viewMonth = DateTime(_viewMonth.year, _viewMonth.month - 1));

  void _nextMonth() =>
      setState(() => _viewMonth = DateTime(_viewMonth.year, _viewMonth.month + 1));

  bool _isToday(DateTime d)    => _isSameDay(d, _today);
  bool _isSelected(DateTime d) => _isSameDay(d, _selected);

  static bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  List<DateTime?> _buildGridDays() {
    final firstOfMonth = DateTime(_viewMonth.year, _viewMonth.month, 1);
    final leadingBlanks = firstOfMonth.weekday - 1;
    final daysInMonth =
        DateUtils.getDaysInMonth(_viewMonth.year, _viewMonth.month);

    return [
      ...List<DateTime?>.filled(leadingBlanks, null),
      ...List.generate(
        daysInMonth,
        (i) => DateTime(_viewMonth.year, _viewMonth.month, i + 1),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final gridDays = _buildGridDays();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        top: 12,
        left: AppSpacing.sm,
        right: AppSpacing.sm,
        bottom: MediaQuery.of(context).padding.bottom + AppSpacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.outlineVariant,
                borderRadius: AppSpacing.borderRadiusFull,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _buildMonthHeader(),
          const SizedBox(height: AppSpacing.sm),
          _buildWeekdayRow(),
          const SizedBox(height: AppSpacing.xs),
          _buildDayGrid(gridDays),
          const SizedBox(height: AppSpacing.xs),
        ],
      ),
    );
  }

  Widget _buildMonthHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _ArrowButton(
          icon: Icons.chevron_left_rounded,
          onTap: _prevMonth,
        ),
        Text(
          DateFormat('MMM yyyy').format(_viewMonth),
          style: AppTypography.headlineMd,
        ),
        _ArrowButton(
          icon: Icons.chevron_right_rounded,
          onTap: _nextMonth,
        ),
      ],
    );
  }

  Widget _buildWeekdayRow() {
    const labels = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
    return Row(
      children: labels.map((l) {
        return Expanded(
          child: Center(
            child: Text(
              l,
              style: AppTypography.labelCaps.copyWith(
                color: AppColors.outline,
                fontSize: 11,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDayGrid(List<DateTime?> days) {
    final remainder = days.length % 7;
    if (remainder != 0) {
      days = [...days, ...List<DateTime?>.filled(7 - remainder, null)];
    }

    return Column(
      children: List.generate(days.length ~/ 7, (row) {
        return Row(
          children: List.generate(7, (col) {
            final date = days[row * 7 + col];
            return Expanded(child: _DayCell(
              date:       date,
              isToday:    date != null && _isToday(date),
              isSelected: date != null && _isSelected(date),
              onTap: date == null ? null : () {
                setState(() => _selected = date);
                widget.onDateSelected(date);
                Navigator.of(context).pop(date);
              },
            ));
          }),
        );
      }),
    );
  }
}

class _DayCell extends StatelessWidget {
  final DateTime? date;
  final bool isToday;
  final bool isSelected;
  final VoidCallback? onTap;

  const _DayCell({
    required this.date,
    required this.isToday,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (date == null) return const SizedBox(height: 48);

    Color textColor;
    Decoration? decoration;

    if (isSelected) {
      decoration = BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primary.withValues(alpha: 0.15),
        border: Border.all(color: AppColors.primary, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 10,
          ),
        ],
      );
      textColor = AppColors.primary;
    } else if (isToday) {
      decoration = BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primary.withValues(alpha: 0.08),
      );
      textColor = AppColors.primary;
    } else {
      textColor = AppColors.onSurface;
    }

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 40,
            height: 40,
            decoration: decoration,
            child: Center(
              child: Text(
                date!.day.toString(),
                style: AppTypography.bodyMd.copyWith(
                  color: textColor,
                  fontWeight: isSelected || isToday
                      ? FontWeight.w700
                      : FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ArrowButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: AppColors.glassCard(
          borderRadius: AppSpacing.borderRadiusFull,
        ),
        child: Center(
          child: Icon(icon, color: AppColors.onSurface, size: 20),
        ),
      ),
    );
  }
}
