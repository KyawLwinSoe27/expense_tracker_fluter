import 'package:expense_tracker/config/spacing_constants.dart';
import 'package:expense_tracker/shared/widgets/spending_by_category_pie_chart.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
      bottomNavigationBar: BottomNavigationBar(items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home, color: Colors.black,), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart, color: Colors.black), label: 'Add'),
        BottomNavigationBarItem(icon: Icon(Icons.settings, color: Colors.black), label: 'Analytics'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart, color: Colors.black), label: 'Search'),
        BottomNavigationBarItem(icon: Icon(Icons.settings, color: Colors.black), label: 'Settings'),
      ])
    );
  }
}

class MiniAnalyticsCard extends StatelessWidget {
  const MiniAnalyticsCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 2, blurRadius: 5, offset: Offset(0, 3))],
            ),
            width: double.infinity,
            child: Column(children: [Icon(Icons.trending_up), Text('VS Last Month'), Text('+12.5%')]),
          ),
        ),
        SpacingConstants.w16,
        Expanded(
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 2, blurRadius: 5, offset: Offset(0, 3))],
            ),
            width: double.infinity,
            child: Column(children: [Icon(Icons.calendar_month), Text('Days Left'), Text('9 days')]),
          ),
        ),
      ],
    );
  }
}

class RecentTransactionsCard extends StatelessWidget {
  const RecentTransactionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), spreadRadius: 2, blurRadius: 5, offset: Offset(0, 3))],
      ),
      child: Column(
        children: [
          Row(children: [Text('Recent Transactions'), Spacer(), Text('View All')]),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: 5,
              itemBuilder: (context, index) {
                final List<Map<String, dynamic>> transactions = [
                  {'image': 'https://randomuser.me/api/portraits/men/1.jpg', 'title': 'Starbucks Coffee', 'date': '2025-10-08', 'amount': 5.75, 'category': 'Food & Drink'},
                  {'image': 'https://randomuser.me/api/portraits/women/2.jpg', 'title': 'Amazon Purchase', 'date': '2025-10-07', 'amount': 49.99, 'category': 'Shopping'},
                  {'image': 'https://randomuser.me/api/portraits/men/3.jpg', 'title': 'Uber Ride', 'date': '2025-10-06', 'amount': 12.40, 'category': 'Transport'},
                  {'image': 'https://randomuser.me/api/portraits/women/4.jpg', 'title': 'Spotify Subscription', 'date': '2025-10-05', 'amount': 9.99, 'category': 'Entertainment'},
                  {'image': 'https://randomuser.me/api/portraits/men/5.jpg', 'title': 'Gym Membership', 'date': '2025-10-04', 'amount': 30.00, 'category': 'Health'},
                ];
                final tx = transactions[index];
                return TransactionItem(image: tx['image'], title: tx['title'], date: tx['date'], amount: tx['amount'], category: tx['category']);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TransactionItem extends StatelessWidget {
  const TransactionItem({super.key, required this.image, required this.title, required this.date, required this.amount, required this.category});
  final String image;
  final String title;
  final String date;
  final double amount;
  final String category;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(backgroundImage: NetworkImage(image)),
      title: Text(title),
      subtitle: Row(
        children: [
          Text(category, style: TextStyle(color: Colors.grey, fontSize: 12)),
          Text(date),
        ],
      ),
      trailing: Text('\$${amount.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}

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

class TotalSpentCard extends StatelessWidget {
  const TotalSpentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.fromRGBO(74, 56, 232, 1), // top-left color
            Color.fromRGBO(114, 22, 211, 1), // bottom-right color
          ],
          // stops: [0.8, 0.2], // 10% strong at top-left, 90% at bottom-right
        ),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Total Spent This Month'), Text('\$1,250.00')]),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Color.fromRGBO(87, 66, 213, 1)),
                child: Icon(Icons.attach_money),
              ),
            ],
          ),
          SpacingConstants.h24,
          Row(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Budget: \$3,500'), Text('Remaining: \$653')]),
          SpacingConstants.h24,
          Row(crossAxisAlignment: CrossAxisAlignment.center, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('81.3%'), Text('9 days left')]),
          SpacingConstants.h24,
        ],
      ),
    );
  }
}
