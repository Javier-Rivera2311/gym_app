import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class HeaderSection extends StatelessWidget {
  final bool isDesktop;
  final bool isTablet;

  const HeaderSection({super.key, required this.isDesktop, required this.isTablet});

  @override
  Widget build(BuildContext context) {
    final titleSize = isDesktop ? 42.0 : (isTablet ? 36.0 : 32.0);
    final subtitleSize = isDesktop ? 17.0 : (isTablet ? 16.0 : 15.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tus Rutinas',
          style: TextStyle(
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Mantén tu progreso consistente',
          style: TextStyle(
            fontSize: subtitleSize,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
