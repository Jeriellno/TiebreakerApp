import 'package:flutter/material.dart';

class ComparisonTable extends StatelessWidget {
  final List<String> comparison;

  const ComparisonTable({super.key, required this.comparison});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Key Comparison Points',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            ...comparison.map((point) => ListTile(
                  leading: const Icon(Icons.compare_arrows, color: Colors.blue),
                  title: Text(
                    point,
                    style: const TextStyle(fontSize: 14),
                  ),
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                )),
            if (comparison.isEmpty)
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text('No comparison data provided.'),
              ),
          ],
        ),
      ),
    );
  }
}