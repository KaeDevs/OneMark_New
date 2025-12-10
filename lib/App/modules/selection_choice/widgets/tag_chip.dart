import 'package:flutter/material.dart';

class TagChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const TagChip({super.key, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = selected ? Theme.of(context).colorScheme.primary : Theme.of(context).chipTheme.backgroundColor;
    final fg = selected ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).textTheme.bodyMedium?.color;
    final bord = selected ? null : Border.all(color: Colors.grey);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          border: bord,
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(label, style: TextStyle(color: fg)),
      ),
    );
  }
}
