import 'package:expense_tracker/config/spacing_constants.dart';
import 'package:flutter/material.dart';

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