import 'package:flutter/material.dart';

class ProsConsWidget extends StatelessWidget {
  final List<String> pros;
  final List<String> cons;

  const ProsConsWidget({super.key, required this.pros, required this.cons});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildColumn('Pros', pros, Colors.green)),
        const SizedBox(width: 8),
        Expanded(child: _buildColumn('Cons', cons, Colors.red)),
      ],
    );
  }

  Widget _buildColumn(String title, List<String> items, Color color) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
            ),
            const Divider(),
            ...items.map((item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        title == 'Pros' ? Icons.check_circle_outline : Icons.remove_circle_outline,
                        size: 16,
                        color: color,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          item,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}