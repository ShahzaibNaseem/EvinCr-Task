import 'package:flutter/material.dart';
import '../../utils/app_constants.dart';

class WeightCard extends StatelessWidget {
  final double weight;
  final String unit;
  final double trendKg;

  const WeightCard({
    super.key,
    required this.weight,
    this.unit = 'kg',
    required this.trendKg,
  });

  @override
  Widget build(BuildContext context) {
    final isGain  = trendKg >= 0;
    final trendColor = isGain ? AppColors.tertiary : AppColors.success;
    final trendIcon  = isGain ? Icons.trending_up_rounded : Icons.trending_down_rounded;
    final trendText  = isGain
        ? '+${trendKg.toStringAsFixed(1)}$unit'
        : '${trendKg.toStringAsFixed(1)}$unit';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: AppColors.glassCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    weight.toStringAsFixed(0),
                    style: AppTypography.dataLg,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    unit,
                    style: AppTypography.labelCaps.copyWith(
                      color: AppColors.outline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(trendIcon, size: 14, color: trendColor),
                  const SizedBox(width: 2),
                  Text(
                    trendText,
                    style: AppTypography.labelCaps.copyWith(
                      color: trendColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          Text(
            'Weight',
            style: AppTypography.headlineMd.copyWith(
              color: AppColors.outline,
            ),
          ),
        ],
      ),
    );
  }
}
