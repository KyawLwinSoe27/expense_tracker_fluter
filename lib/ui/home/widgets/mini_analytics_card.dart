import 'package:expense_tracker/config/spacing_constants.dart';
import 'package:flutter/material.dart';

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