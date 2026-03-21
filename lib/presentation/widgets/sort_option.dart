import 'package:flutter/material.dart';
import 'package:pokedex_flutter_challenge/presentation/screens/home_screen.dart';
class SortOption extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isSelected;

  const SortOption({super.key, required this.label, required this.onTap, this.isSelected = false,});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off, size: 18,
              color: HomeScreen.pokedexRed,
            ),
            const SizedBox(width: 12),
            Text(label, style: TextStyle(fontSize: 14,fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,)),
          ],
        ),
      ),
    );
  }
}