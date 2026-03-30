import 'package:flutter/material.dart';
import '../models/decision_model.dart';

class SwotWidget extends StatelessWidget {
  final SwotData swot;

  const SwotWidget({super.key, required this.swot});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            'SWOT Analysis',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          childAspectRatio: 1.2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          children: [
            _swotCard('Strengths', swot.strengths, Colors.blue.shade100, Colors.blue.shade900),
            _swotCard('Weaknesses', swot.weaknesses, Colors.orange.shade100, Colors.orange.shade900),
            _swotCard('Opportunities', swot.opportunities, Colors.green.shade100, Colors.green.shade900),
            _swotCard('Threats', swot.threats, Colors.red.shade100, Colors.red.shade900),
          ],
        ),
      ],
    );
  }

  Widget _swotCard(String label, List<String> items, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: ListView(
              children: items
                  .map((i) => Text('• $i', style: TextStyle(fontSize: 11, color: textColor)))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}