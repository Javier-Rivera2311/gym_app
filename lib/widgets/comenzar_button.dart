import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class ComenzarButton extends StatelessWidget {
  const ComenzarButton({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isLarge = screenWidth >= 768;
    final buttonHeight = isLarge ? 48.0 : 44.0;
    final fontSize = isLarge ? 16.0 : 15.0;
    final iconSize = isLarge ? 20.0 : 18.0;
    
    return SizedBox(
      width: double.infinity,
      height: buttonHeight,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Comenzar rutina',
              style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600, letterSpacing: 0.2),
            ),
            const SizedBox(width: 8),
            Icon(Icons.arrow_forward, size: iconSize),
          ],
        ),
      ),
    );
  }
}
