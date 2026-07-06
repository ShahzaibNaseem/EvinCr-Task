import 'package:flutter/material.dart';
import '../../utils/app_constants.dart';

class HydrationCard extends StatefulWidget {
  final int targetMl;
  final int loggedMl;
  final int addAmountMl;
  final ValueChanged<int>? onLog;

  const HydrationCard({
    super.key,
    this.targetMl   = 2000,
    this.loggedMl   = 0,
    this.addAmountMl = 500,
    this.onLog,
  });

  @override
  State<HydrationCard> createState() => _HydrationCardState();
}

class _HydrationCardState extends State<HydrationCard> {
  late int _logged;
  bool _justLogged = false;

  @override
  void initState() {
    super.initState();
    _logged = widget.loggedMl;
  }

  void _handleLog() {
    setState(() {
      _logged = (_logged + widget.addAmountMl).clamp(0, widget.targetMl * 2);
      _justLogged = true;
    });
    widget.onLog?.call(_logged);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _justLogged = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pct      = ((_logged / widget.targetMl) * 100).clamp(0, 100).round();
    final fillRatio= (_logged / widget.targetMl).clamp(0.0, 1.0);
    final liters   = widget.targetMl / 1000;

    return Container(
      decoration: AppColors.glassCard(),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$pct%',
                        style: AppTypography.displayLg.copyWith(
                          color: AppColors.primaryContainer,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Hydration',
                        style: AppTypography.headlineMd,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _logged == 0 ? 'Log Now' : '$_logged ml logged',
                        style: AppTypography.labelCaps.copyWith(
                          color: AppColors.outline,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 96,
                  height: 120,
                  child: _VerticalScale(
                    fillRatio: fillRatio,
                    targetLabel: '${liters.toStringAsFixed(0)} L',
                    currentMl: _logged,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: _justLogged ? null : _handleLog,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: _justLogged
                    ? AppColors.primaryContainer.withValues(alpha: 0.4)
                    : AppColors.primaryContainer.withValues(alpha: 0.2),
                border: const Border(
                  top: BorderSide(
                    color: Color(0x0DFFFFFF),
                    width: 1,
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  _justLogged
                      ? 'ADDED!'
                      : '${widget.addAmountMl} ML ADDED TO WATER LOG',
                  style: AppTypography.labelCaps.copyWith(
                    color: AppColors.primaryContainer,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VerticalScale extends StatelessWidget {
  final double fillRatio;
  final String targetLabel;
  final int currentMl;

  const _VerticalScale({
    required this.fillRatio,
    required this.targetLabel,
    required this.currentMl,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              targetLabel,
              style: AppTypography.labelCaps.copyWith(
                fontSize: 10,
                color: AppColors.outline,
              ),
            ),
            Text(
              '0 L',
              style: AppTypography.labelCaps.copyWith(
                fontSize: 10,
                color: AppColors.outline,
              ),
            ),
          ],
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: AppSpacing.borderRadiusMd,
                  border: Border.all(
                    color: AppColors.outlineVariant.withValues(alpha: 0.5),
                  ),
                ),
              ),
              FractionallySizedBox(
                heightFactor: fillRatio,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        AppColors.primaryContainer,
                        AppColors.primary,
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                    borderRadius: AppSpacing.borderRadiusMd,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryContainer.withValues(alpha: 0.4),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ),
              if (currentMl > 0)
                Positioned(
                  bottom: 6,
                  child: Text(
                    '${currentMl}ml',
                    style: AppTypography.labelCaps.copyWith(
                      fontSize: 10,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
