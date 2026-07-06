import 'package:flutter/material.dart';
import '../../models/workout_model.dart';
import '../../utils/app_constants.dart';

class WorkoutDayRow extends StatelessWidget {
  final String dayName;
  final String dayNumber;
  final WorkoutModel? workout;

  const WorkoutDayRow({
    super.key,
    required this.dayName,
    required this.dayNumber,
    this.workout,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasWorkout = workout != null;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.marginMobile,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 48,
            child: Column(
              children: [
                Text(
                  dayName.toUpperCase(),
                  style: AppTypography.labelCaps.copyWith(
                    color: hasWorkout ? AppColors.outline : AppColors.outlineVariant,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  dayNumber,
                  style: AppTypography.headlineMd.copyWith(
                    color: hasWorkout ? AppColors.onSurface : AppColors.outlineVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: hasWorkout
                ? _buildWorkoutCard(workout!)
                : const SizedBox(
                    height: 52.0,
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutCard(WorkoutModel w) {
    return Container(
      decoration: AppColors.glassCard(
        borderRadius: AppSpacing.borderRadiusLg,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 1.5,
              color: Colors.white,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14.0, 12.0, 12.0, 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      w.icon,
                      size: 14.0,
                      color: AppColors.outline,
                    ),
                    const SizedBox(width: 6.0),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6.0,
                        vertical: 2.0,
                      ),
                      decoration: BoxDecoration(
                        color: w.backgroundColor,
                        borderRadius: AppSpacing.borderRadiusSm,
                      ),
                      child: Text(
                        w.type.toUpperCase(),
                        style: AppTypography.labelCaps.copyWith(
                          color: w.themeColor,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        w.title,
                        style: AppTypography.subheading.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    Text(
                      w.duration,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.outline,
                        fontSize: 12,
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
}
