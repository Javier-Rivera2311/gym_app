import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Padding inferior del sistema (barra de gestos / botones del dispositivo)
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return BottomAppBar(
      color: Colors.white,
      elevation: 8,
      shadowColor: Colors.black12,
      notchMargin: 10,
      shape: const CircularNotchedRectangle(),
      // padding: 0 para controlarlo manualmente
      padding: EdgeInsets.zero,
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.divider, width: 1),
          ),
        ),
        // Alto fijo de 60 + padding del sistema
        height: 60 + bottomPadding,
        padding: EdgeInsets.only(bottom: bottomPadding),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _NavItem(
              icon: Icons.home_outlined,
              iconFilled: Icons.home_rounded,
              label: 'Inicio',
              index: 0,
              current: _currentIndex,
              onTap: (i) => setState(() => _currentIndex = i),
            ),
            _NavItem(
              icon: Icons.assignment_outlined,
              iconFilled: Icons.assignment,
              label: 'Rutinas',
              index: 1,
              current: _currentIndex,
              onTap: (i) => setState(() => _currentIndex = i),
            ),
            // Espacio para el FAB central
            const SizedBox(width: 56),
            _NavItem(
              icon: Icons.bar_chart_outlined,
              iconFilled: Icons.bar_chart_rounded,
              label: 'Progreso',
              index: 2,
              current: _currentIndex,
              onTap: (i) => setState(() => _currentIndex = i),
            ),
            _NavItem(
              icon: Icons.person_outline_rounded,
              iconFilled: Icons.person_rounded,
              label: 'Perfil',
              index: 3,
              current: _currentIndex,
              onTap: (i) => setState(() => _currentIndex = i),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData iconFilled;
  final String label;
  final int index;
  final int current;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.icon,
    required this.iconFilled,
    required this.label,
    required this.index,
    required this.current,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = current == index;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        // Ancho flexible en lugar de padding horizontal fijo
        width: 64,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isActive ? iconFilled : icon,
                size: 24,
                color: isActive ? AppColors.primary : AppColors.textTertiary,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                style: TextStyle(
                  fontSize: 11,
                  color: isActive ? AppColors.primary : AppColors.textSecondary,
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}