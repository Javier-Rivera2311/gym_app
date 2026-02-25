import 'package:flutter/material.dart';

class AppColors {
  // Color principal - Naranja cobre
  static const Color primary = Color(0xFFE85D04);
  static const Color primaryLight = Color(0xFFF77F00);
  static const Color primaryDark = Color(0xFFDC2F02);
  
  // Gradientes
  static const Color gradientStart = Color(0xFFE85D04);
  static const Color gradientEnd = Color(0xFFF77F00);
  
  // Colores de fondo
  static const Color background = Color(0xFFFFFBF7);
  static const Color cardBackground = Colors.white;
  
  // Colores de texto
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B6B6B);
  static const Color textTertiary = Color(0xFF9E9E9E);
  
  // Colores de acento
  static const Color accent = Color(0xFF9D4EDD);
  static const Color success = Color(0xFF06D6A0);
  static const Color warning = Color(0xFFFCAA67);
  static const Color error = Color(0xFFEF476F);
  
  // Colores UI
  static const Color divider = Color(0xFFE8E8E8);
  static const Color border = Color(0xFFDDDDDD);
  
  // Función helper para obtener colores con opacidad
  static Color withOpacity(Color color, double opacity) {
    return color.withValues(alpha: opacity);
  }
}
