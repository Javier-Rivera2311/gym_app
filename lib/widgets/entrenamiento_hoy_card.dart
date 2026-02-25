import 'package:flutter/material.dart';
import '../models/rutina.dart';
import '../config/app_colors.dart';

class EntrenamientoHoyCard extends StatelessWidget {
  final Rutina rutina;
  final bool isDesktop;
  final bool isTablet;
  
  const EntrenamientoHoyCard({
    super.key,
    required this.rutina,
    required this.isDesktop,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    final padding = isDesktop ? 32.0 : (isTablet ? 28.0 : 24.0);
    final titleSize = isDesktop ? 32.0 : (isTablet ? 28.0 : 26.0);
    final iconSize = isDesktop ? 22.0 : (isTablet ? 20.0 : 18.0);
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.gradientStart,
            AppColors.gradientEnd,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.withOpacity(AppColors.primary, 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.fitness_center, size: iconSize, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Text(
                'ENTRENAMIENTO DE HOY',
                style: TextStyle(
                  fontSize: isDesktop ? 13 : 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          SizedBox(height: isDesktop ? 24 : 18),

          // Nombre rutina
          Text(
            rutina.nombre,
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          SizedBox(height: isDesktop ? 16 : 12),

          // Metadata
          Wrap(
            spacing: 20,
            runSpacing: 10,
            children: [
              _buildMetaChip(Icons.list_alt, '${rutina.ejercicios} ejercicios', isDesktop || isTablet),
              _buildMetaChip(Icons.schedule, rutina.tiempo, isDesktop || isTablet),
            ],
          ),
          SizedBox(height: isDesktop ? 24 : 20),

          // Botón
          _buildButton(isDesktop || isTablet),
        ],
      ),
    );
  }

  Widget _buildMetaChip(IconData icon, String label, bool isLarge) {
    final iconSize = isLarge ? 18.0 : 16.0;
    final fontSize = isLarge ? 15.0 : 14.0;
    
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: iconSize, color: Colors.white.withValues(alpha: 0.9)),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            color: Colors.white.withValues(alpha: 0.9),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildButton(bool isLarge) {
    final buttonHeight = isLarge ? 52.0 : 48.0;
    final fontSize = isLarge ? 17.0 : 16.0;
    final iconSize = isLarge ? 24.0 : 22.0;
    
    return SizedBox(
      width: double.infinity,
      height: buttonHeight,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: AppColors.primary,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Comenzar ahora',
              style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w700, letterSpacing: 0.3),
            ),
            const SizedBox(width: 10),
            Icon(Icons.play_arrow_rounded, size: iconSize),
          ],
        ),
      ),
    );
  }
}
