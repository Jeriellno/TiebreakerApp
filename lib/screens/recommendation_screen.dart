import 'package:flutter/material.dart';
import '../models/decision_model.dart';
import 'pros_cons_screen.dart';
import 'comparison_screen.dart';
import 'swot_screen.dart';

class RecommendationScreen extends StatelessWidget {
  final DecisionResult result;

  const RecommendationScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final Color confidenceColor = result.confidence >= 75 
        ? Colors.green 
        : (result.confidence >= 50 ? Colors.orange : Colors.red);

    return Scaffold(
      appBar: AppBar(title: const Text('Our Verdict')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Analysis Confidence',
              style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            // Circular scaling bar with percentage inside
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 140,
                  height: 140,
                  child: CircularProgressIndicator(
                    value: result.confidence / 100,
                    strokeWidth: 12,
                    backgroundColor: Colors.grey.shade200,
                    color: confidenceColor,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Text('${result.confidence}%', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: confidenceColor)),
              ],
            ),
            const SizedBox(height: 30),
            // Smart short description note
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: confidenceColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: confidenceColor.withOpacity(0.3)),
              ),
              child: Text(
                result.recommendation,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, height: 1.4),
              ),
            ),
            const SizedBox(height: 40),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Detailed Breakdowns:', style: TextStyle(fontSize: 16, color: Colors.grey)),
            ),
            const Divider(),
            _navButton(
              context, 
              'Pros & Cons', 
              Icons.thumbs_up_down, 
              ProsConsScreen(result: result)
            ),
            _navButton(
              context, 
              'Comparison Analysis', 
              Icons.compare_arrows, 
              ComparisonScreen(result: result)
            ),
            _navButton(
              context, 
              'SWOT Analysis', 
              Icons.grid_view, 
              SwotScreen(result: result)
            ),
          ],
        ),
      ),
    );
  }

  Widget _navButton(BuildContext context, String label, IconData icon, Widget target) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(label),
        trailing: const Icon(Icons.chevron_right),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => target),
        ),
      ),
    );
  }
}