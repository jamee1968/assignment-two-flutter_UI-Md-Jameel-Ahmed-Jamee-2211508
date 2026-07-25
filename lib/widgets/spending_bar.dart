import 'package:flutter/material.dart';

class SpendingBar extends StatelessWidget {
  final String category;
  final double amount;
  final String percentLabel;
  final double percentValue; // 0.0 to 1.0
  final Color color;

  const SpendingBar({
    super.key,
    required this.category,
    required this.amount,
    required this.percentLabel,
    required this.percentValue,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(category, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              Text(
                "\$${amount.toStringAsFixed(2)} ($percentLabel)",
                style: const TextStyle(fontSize: 13, color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: percentValue,
              minHeight: 8,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }
}