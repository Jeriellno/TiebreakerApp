import 'package:flutter/material.dart';
import '../models/decision_model.dart';

class ComparisonScreen extends StatelessWidget {
  final DecisionResult result;
  const ComparisonScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Comparison')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: result.comparison.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              result.comparison[index],
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
          );
        },
      ),
    );
  }
}