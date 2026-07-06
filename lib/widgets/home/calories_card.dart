import 'package:flutter/material.dart';
import '../../utils/app_constants.dart';

class CaloriesCard extends StatelessWidget {
  final int consumed;
  final int total;

  const CaloriesCard({
    super.key,
    required this.consumed,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final remaining = total - consumed;
    final progress  = (consumed / total).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: AppColors.glassCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                consumed.toString(),
                style: AppTypography.dataLg,
              ),
              const SizedBox(width: 4),
              Text(
                'Calories',
                style: AppTypography.labelCaps.copyWith(
                  color: AppColors.outline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '$remaining Remaining',
            style: AppTypography.labelCaps.copyWith(
              color: AppColors.outlineVariant,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Column(
            children: [
              ClipRRect(
                borderRadius: AppSpacing.borderRadiusFull,
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: AppColors.surfaceContainer,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primaryContainer,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '0',
                    style: AppTypography.labelCaps.copyWith(
                      fontSize: 10,
                      color: AppColors.outline,
                    ),
                  ),
                  Text(
                    total.toString(),
                    style: AppTypography.labelCaps.copyWith(
                      fontSize: 10,
                      color: AppColors.outline,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
