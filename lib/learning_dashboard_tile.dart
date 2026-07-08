import 'package:flutter/material.dart';

class LearningDashboardTitle extends StatelessWidget {
  const LearningDashboardTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Learning Dashboard",
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(
          "Practising ListView, GridView, Card and ListTile.",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ],
    );
  }
}