import 'package:flutter/material.dart';
import '../models/rutina.dart';
import '../data/rutinas_data.dart';
import '../config/app_colors.dart';
import '../widgets/header_section.dart';
import '../widgets/seccion_guardadas.dart';
import '../widgets/rutinas_grid.dart';
import '../widgets/entrenamiento_hoy_card.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/fab_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Breakpoints responsivos
        final isDesktop = constraints.maxWidth >= 1200;
        final isTablet = constraints.maxWidth >= 768 && constraints.maxWidth < 1200;
        final isMobile = constraints.maxWidth < 768;
        
        // Padding responsivo
        final horizontalPadding = isDesktop ? 80.0 : (isTablet ? 40.0 : 20.0);
        final verticalPadding = isDesktop ? 40.0 : (isTablet ? 32.0 : 28.0);
        
        // Ancho máximo del contenido
        final maxWidth = isDesktop ? 1400.0 : double.infinity;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: verticalPadding,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: maxWidth),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HeaderSection(isDesktop: isDesktop, isTablet: isTablet),
                            SizedBox(height: isDesktop ? 36 : 28),
                            
                            // Card: Entrenamiento de hoy
                            EntrenamientoHoyCard(
                              rutina: rutinaHoy,
                              isDesktop: isDesktop,
                              isTablet: isTablet,
                            ),
                            SizedBox(height: isDesktop ? 36 : 28),

                            // Sección Guardadas
                            const SeccionGuardadas(),
                            SizedBox(height: isDesktop ? 20 : 12),

                            // Grid/Lista de rutinas guardadas
                            RutinasGrid(
                              isDesktop: isDesktop,
                              isTablet: isTablet,
                            ),
                            const SizedBox(height: 100),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom Navigation Bar (solo en móvil)
          bottomNavigationBar: isMobile ? const BottomNavBar() : null,

          // FAB central (solo en móvil)
          floatingActionButton: isMobile ? const FABButton() : null,
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        );
      },
    );
  }
}
