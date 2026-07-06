import 'package:flutter/material.dart';
import 'calories_card.dart';
import 'weight_card.dart';
import 'hydration_card.dart';
import '../../utils/app_constants.dart';

class InsightsGrid extends StatelessWidget {
  final int caloriesConsumed;
  final int caloriesTotal;
  final double weight;
  final double weightTrend;
  final int hydrationLoggedMl;
  final int hydrationTargetMl;

  const InsightsGrid({
    super.key,
    this.caloriesConsumed = 550,
    this.caloriesTotal    = 2500,
    this.weight           = 75.0,
    this.weightTrend      = 1.6,
    this.hydrationLoggedMl= 0,
    this.hydrationTargetMl= 2000,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: CaloriesCard(
                  consumed: caloriesConsumed,
                  total:    caloriesTotal,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: WeightCard(
                  weight:   weight,
                  trendKg:  weightTrend,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        HydrationCard(
          loggedMl:    hydrationLoggedMl,
          targetMl:    hydrationTargetMl,
        ),
      ],
    );
  }
}
