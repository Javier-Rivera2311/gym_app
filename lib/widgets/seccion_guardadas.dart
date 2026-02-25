import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class SeccionGuardadas extends StatelessWidget {
  const SeccionGuardadas({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Guardadas',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            letterSpacing: -0.3,
          ),
        ),
        GestureDetector(
          onTap: () {
            // TODO: navegar a todas las rutinas
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.withOpacity(AppColors.primary, 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Ver todas',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
