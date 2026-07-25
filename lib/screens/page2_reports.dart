import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/spending_bar.dart';

class Page2Reports extends StatelessWidget {
  const Page2Reports({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppHeader(studentName: "Md. Jameel Ahmed Jamee"),
            const SizedBox(height: 20),

            const Text(
              "Monthly Spending Report",
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Total expenses card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(14),
  boxShadow: [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.12),
      blurRadius: 6,
      offset: const Offset(0, 3),
    ),
  ],
),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Total Expenses (Last 30 days)",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "-\$1270.00",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: const [
                      Icon(Icons.arrow_upward, color: Colors.red, size: 14),
                      SizedBox(width: 4),
                      Text(
                        "Up 12% from last month",
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Spending breakdown card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(14),
  boxShadow: [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.12),
      blurRadius: 6,
      offset: const Offset(0, 3),
    ),
  ],
),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Spending Breakdown",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const SpendingBar(
                    category: "Food & Drink",
                    amount: 450.00,
                    percentLabel: "35%",
                    percentValue: 0.35,
                    color: Colors.red,
                  ),
                  const SpendingBar(
                    category: "Shopping",
                    amount: 320.00,
                    percentLabel: "25%",
                    percentValue: 0.25,
                    color: Colors.deepPurple,
                  ),
                  const SpendingBar(
                    category: "Housing",
                    amount: 280.00,
                    percentLabel: "22%",
                    percentValue: 0.22,
                    color: Colors.orange,
                  ),
                  const SpendingBar(
                    category: "Transport",
                    amount: 150.00,
                    percentLabel: "12%",
                    percentValue: 0.12,
                    color: Colors.green,
                  ),
                  const SpendingBar(
                    category: "Other",
                    amount: 70.00,
                    percentLabel: "6%",
                    percentValue: 0.06,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}