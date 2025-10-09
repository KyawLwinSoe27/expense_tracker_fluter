import 'package:expense_tracker/config/spacing_constants.dart';
import 'package:flutter/material.dart';

import '../../shared/widgets/spending_by_category_pie_chart.dart';

class SpendingByCategoryCard extends StatelessWidget {
  const SpendingByCategoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 2, blurRadius: 5, offset: Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Spending by Category'),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.grey.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                child: Text('January 2025'),
              ),
            ],
          ),
          SpacingConstants.h16,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(child: SpendingByCategoryPieChart()),
              SpacingConstants.w16,
              Expanded(
                child: SizedBox(
                  height: 240,
                  child: ListView.builder(
                    itemBuilder: (context, index) {
                      final categories = [
                        {'color': Colors.blue, 'category': 'Food', 'amount': 400.0, 'percentage': 32.0},
                        {'color': Colors.yellow, 'category': 'Transport', 'amount': 250.0, 'percentage': 20.0},
                        {'color': Colors.red, 'category': 'Shopping', 'amount': 300.0, 'percentage': 24.0},
                        {'color': Colors.green, 'category': 'Entertainment', 'amount': 200.0, 'percentage': 16.0},
                        {'color': Colors.purple, 'category': 'Others', 'amount': 100.0, 'percentage': 8.0},
                      ];
                      final category = categories[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: SpendByCategoryWidget(
                          color: category['color'] as Color,
                          category: category['category'] as String,
                          amount: category['amount'] as double,
                          percentage: category['percentage'] as double,
                        ),
                      );
                    },
                    itemCount: 5,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SpendByCategoryWidget extends StatelessWidget {
  const SpendByCategoryWidget({super.key, required this.color, required this.category, required this.amount, required this.percentage});
  final Color color;
  final String category;
  final double amount;
  final double percentage;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
        ),
        SpacingConstants.w8,
        Text(category),
        Spacer(),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('\$${amount.toStringAsFixed(2)}'), Text('${percentage.toStringAsFixed(1)}%')]),
      ],
    );
  }
}