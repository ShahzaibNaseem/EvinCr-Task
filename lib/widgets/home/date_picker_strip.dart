import 'package:flutter/material.dart';
import '../../utils/app_constants.dart';

class DayData {
  final String label;
  final int dayNumber;
  final DateTime date;
  final bool hasEvent;

  const DayData({
    required this.label,
    required this.dayNumber,
    required this.date,
    this.hasEvent = false,
  });
}

class DatePickerStrip extends StatelessWidget {
  final List<DayData> days;
  final int activeIndex;
  final ValueChanged<int>? onDayTapped;

  const DatePickerStrip({
    super.key,
    required this.days,
    required this.activeIndex,
    this.onDayTapped,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: List.generate(days.length, (i) {
          final day    = days[i];
          final active = i == activeIndex;

          return GestureDetector(
            onTap: () => onDayTapped?.call(i),
            child: Padding(
              padding: const EdgeInsets.only(right: AppSpacing.md),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    day.label,
                    style: AppTypography.labelCaps.copyWith(
                      color: active ? AppColors.primary : AppColors.outline,
                    ),
                  ),
                  const SizedBox(height: 8),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 40,
                    height: 40,
                    decoration: active
                        ? BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary.withValues(alpha: 0.1),
                            border: Border.all(
                              color: AppColors.primary,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.3),
                                blurRadius: 12,
                                spreadRadius: 0,
                              ),
                            ],
                          )
                        : AppColors.glassCard(
                            borderRadius: AppSpacing.borderRadiusFull,
                          ),
                    child: Center(
                      child: Text(
                        day.dayNumber.toString(),
                        style: AppTypography.bodyMd.copyWith(
                          color: active
                              ? AppColors.primary
                              : AppColors.onSurface,
                          fontWeight:
                              active ? FontWeight.w700 : FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: active
                          ? AppColors.primary
                          : Colors.transparent,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
