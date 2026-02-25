import 'package:flutter/material.dart';
import '../models/rutina.dart';
import '../config/app_colors.dart';
import 'activity_icon.dart';
import 'meta_chip.dart';
import 'comenzar_button.dart';

class RutinaCard extends StatelessWidget {
  final Rutina rutina;
  final bool isSelected;

  const RutinaCard({super.key, required this.rutina, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: isSelected
            ? Border.all(color: AppColors.primary, width: 2.5)
            : null,
        boxShadow: [
          BoxShadow(
            color: isSelected 
                ? AppColors.withOpacity(AppColors.primary, 0.15)
                : Colors.black.withValues(alpha: 0.04),
            blurRadius: isSelected ? 16 : 10,
            offset: Offset(0, isSelected ? 4 : 2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ícono de actividad
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: ActivityIcon(
              color: isSelected ? AppColors.primary : AppColors.textPrimary,
            ),
          ),
          const SizedBox(width: 14),

          // Info + botón
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rutina.nombre,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 16,
                  runSpacing: 6,
                  children: [
                    MetaChip(label: '${rutina.ejercicios} ejercicios'),
                    MetaChip(label: rutina.tiempo),
                  ],
                ),
                const SizedBox(height: 14),
                const ComenzarButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
