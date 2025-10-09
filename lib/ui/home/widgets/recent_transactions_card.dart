import 'package:flutter/material.dart';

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