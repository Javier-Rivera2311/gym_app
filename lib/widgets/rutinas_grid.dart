import 'package:flutter/material.dart';
import '../data/rutinas_data.dart';
import 'rutina_card.dart';

class RutinasGrid extends StatelessWidget {
  final bool isDesktop;
  final bool isTablet;

  const RutinasGrid({super.key, required this.isDesktop, required this.isTablet});

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = isDesktop ? 3 : (isTablet ? 2 : 1);
    final spacing = isDesktop ? 20.0 : (isTablet ? 16.0 : 12.0);

    if (crossAxisCount == 1) {
      // Lista para móvil
      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: rutinasGuardadas.length,
        separatorBuilder: (_, __) => SizedBox(height: spacing),
        itemBuilder: (context, index) {
          return RutinaCard(
            rutina: rutinasGuardadas[index],
            isSelected: index == 0,
          );
        },
      );
    }

    // Grid para tablet y desktop
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: isDesktop ? 1.4 : 1.3,
      ),
      itemCount: rutinasGuardadas.length,
      itemBuilder: (context, index) {
        return RutinaCard(
          rutina: rutinasGuardadas[index],
          isSelected: index == 0,
        );
      },
    );
  }
}
