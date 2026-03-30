import 'package:flutter/material.dart';
import '../models/decision_model.dart';

class ProsConsScreen extends StatelessWidget {
  final DecisionResult result;
  const ProsConsScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pros & Cons')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection('Pros', result.pros, Colors.green),
          const SizedBox(height: 20),
          _buildSection('Cons', result.cons, Colors.red),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<String> items, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        const Divider(),
        ...items.map((item) => Card(
          child: ListTile(
            leading: Icon(title == 'Pros' ? Icons.check_circle : Icons.remove_circle, color: color),
            title: Text(item),
          ),
        )),
      ],
    );
  }
}