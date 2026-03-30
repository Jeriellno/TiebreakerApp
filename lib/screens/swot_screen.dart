import 'package:flutter/material.dart';
import '../models/decision_model.dart';

class SwotScreen extends StatelessWidget {
  final DecisionResult result;
  const SwotScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SWOT Analysis')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _swotTile('Strengths', result.swot.strengths, Colors.blue),
          _swotTile('Weaknesses', result.swot.weaknesses, Colors.orange),
          _swotTile('Opportunities', result.swot.opportunities, Colors.teal),
          _swotTile('Threats', result.swot.threats, Colors.deepOrange),
        ],
      ),
    );
  }

  Widget _swotTile(String title, List<String> items, Color color) {
    return ExpansionTile(
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
      initiallyExpanded: true,
      children: items.isEmpty 
        ? [const ListTile(title: Text('None identified'))]
        : items.map((i) => ListTile(
            dense: true,
            leading: const Icon(Icons.fiber_manual_record, size: 12),
            title: Text(i),
          )).toList(),
    );
  }
}