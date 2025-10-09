import 'package:expense_tracker/config/spacing_constants.dart';
import 'package:expense_tracker/ui/home/widgets/mini_analytics_card.dart';
import 'package:expense_tracker/ui/home/widgets/recent_transactions_card.dart';
import 'package:expense_tracker/ui/home/widgets/spending_by_category_card.dart';
import 'package:expense_tracker/ui/home/widgets/total_spend_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: Column(
            children: [
              SpacingConstants.h24,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Hello, Sarah!'), Text('Track your expenses wisely.')]),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Color.fromRGBO(76, 58, 237, 1)),
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                ],
              ),
              SpacingConstants.h24,
              TotalSpentCard(),
              SpacingConstants.h24,
              SpendingByCategoryCard(),
              SpacingConstants.h24,
              RecentTransactionsCard(),
              SpacingConstants.h24,
              MiniAnalyticsCard(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.black),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart, color: Colors.black),
            label: 'Add',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings, color: Colors.black),
            label: 'Analytics',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart, color: Colors.black),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings, color: Colors.black),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
