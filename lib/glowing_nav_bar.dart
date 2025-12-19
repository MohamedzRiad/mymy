import 'package:flutter/material.dart';

class GlowingNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const GlowingNavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.cyan.withOpacity(0.5), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.cyan.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(3, (index) {
          return GestureDetector(
            onTap: () => onTap(index),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _getIcon(index),
                  color: currentIndex == index ? Colors.cyan : Colors.white.withOpacity(0.7),
                  size: 26,
                ),
                const SizedBox(height: 4),
                Text(
                  _getLabel(index),
                  style: TextStyle(
                    color: currentIndex == index ? Colors.cyan : Colors.white.withOpacity(0.7),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  IconData _getIcon(int index) {
    switch (index) {
      case 0:
        return Icons.radar;
      case 1:
        return Icons.chat_bubble_outline;
      case 2:
        return Icons.settings_outlined;
      default:
        return Icons.device_unknown;
    }
  }

  String _getLabel(int index) {
    switch (index) {
      case 0:
        return 'Discover';
      case 1:
        return 'Messages';
      case 2:
        return 'Settings';
      default:
        return '';
    }
  }
}
