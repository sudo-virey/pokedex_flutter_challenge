import 'package:flutter/material.dart';

class PokemonStatRow extends StatelessWidget {
  final String label;
  final int? value;
  final Color color;

  const PokemonStatRow({
    super.key,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final int statValue = value ?? 0;
    final double progress = (statValue / 255.0).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(
              label,
              style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
              textAlign: TextAlign.right,
            ),
          ),
          Container(
            width: 1, height: 16, color: Colors.grey[300],
            margin: const EdgeInsets.symmetric(horizontal: 12),
          ),
          SizedBox(
            width: 30,
            child: Text(statValue.toString().padLeft(3, '0'), style: const TextStyle(fontSize: 12)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: color.withOpacity(0.2),
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
