import 'package:flutter/material.dart';
import '../utils/app_constants.dart';

class NavIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const NavIconButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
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
