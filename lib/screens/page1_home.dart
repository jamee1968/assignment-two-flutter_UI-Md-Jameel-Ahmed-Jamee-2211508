import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/transaction_tile.dart';

class Page1Home extends StatelessWidget {
  const Page1Home({super.key});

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

            // Balance card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total Balance",
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const Icon(Icons.credit_card, color: Colors.white70, size: 20),
                    ],
                  ),
                  const SizedBox(height: 8),
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: "\$8,945",
                          style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: ".32",
                          style: TextStyle(color: Colors.white70, fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Savings: \$5,500",
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      Row(
                        children: const [
                          Text(
                            "Last 30 days: +\$300",
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                          Icon(Icons.arrow_forward, color: Colors.white70, size: 14),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Action buttons
            Row(
  children: [
    Expanded(child: _ActionButton(icon: Icons.swap_horiz, label: "Transfer")),
    const SizedBox(width: 12),
    Expanded(child: _ActionButton(icon: Icons.receipt_long, label: "Pay Bills")),
    const SizedBox(width: 12),
    Expanded(child: _ActionButton(icon: Icons.trending_up, label: "Invest")),
  ],
),
            const SizedBox(height: 24),

            // Recent Transactions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Recent Transactions",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  "View All",
                  style: TextStyle(color: Colors.deepPurple[300], fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 8),

            const TransactionTile(
              icon: Icons.movie_outlined,
              iconBgColor: Colors.red,
              title: "Netflix Subscription",
              subtitle: "Entertainment • Today",
              amount: "\$19.99",
            ),
            const TransactionTile(
              icon: Icons.local_cafe_outlined,
              iconBgColor: Colors.brown,
              title: "Coffee Shop",
              subtitle: "Food & Drink • Today",
              amount: "\$4.50",
            ),
            const TransactionTile(
              icon: Icons.attach_money,
              iconBgColor: Colors.green,
              title: "Salary Deposit",
              subtitle: "Income • Yesterday",
              amount: "+\$3500.00",
              isPositive: true,
            ),
            const TransactionTile(
              icon: Icons.shopping_cart_outlined,
              iconBgColor: Colors.orange,
              title: "Grocery Store",
              subtitle: "Shopping • Yesterday",
              amount: "\$55.80",
            ),
            const TransactionTile(
              icon: Icons.shopping_bag_outlined,
              iconBgColor: Colors.blueGrey,
              title: "Amazon Purchase",
              subtitle: "Shopping • 2 days ago",
              amount: "\$120.45",
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(14),
  boxShadow: [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.12),
      blurRadius: 4,
      spreadRadius: 0,
      offset: const Offset(0, 2),
    ),
  ],
),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.deepPurple, size: 20),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}