import 'package:flutter/material.dart';
import '../../utils/app_constants.dart';

class WeekHeaderCard extends StatelessWidget {
  final String weekTitle;
  final String totalDuration;
  final String dateRange;
  final Color borderTopColor;

  const WeekHeaderCard({
    super.key,
    required this.weekTitle,
    required this.totalDuration,
    required this.dateRange,
    required this.borderTopColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1C2333),
        border: Border(
          top: BorderSide(
            color: borderTopColor,
            width: 2.0,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.marginMobile,
        vertical: AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                weekTitle,
                style: AppTypography.headlineMd.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                totalDuration,
                style: AppTypography.caption.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4.0),
          Text(
            dateRange,
            style: AppTypography.caption.copyWith(
              color: AppColors.outline,
            ),
          ),
        ],
      ),
    );
  }
}
