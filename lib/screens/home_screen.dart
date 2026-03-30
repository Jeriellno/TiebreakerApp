import 'package:flutter/material.dart';
import '../services/gemini_service.dart';
import 'recommendation_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  final GeminiService _geminiService = GeminiService();
  bool _isLoading = false;
  String _headerText = 'Stuck on a decision?';

  Future<void> _handleAnalyze() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() => _isLoading = true);

    try {
      // Fetch AI response
      final result = await _geminiService.analyzeDecision(_controller.text);
      
      if (!mounted) return;

      // Navigate and wait for the user to come back
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RecommendationScreen(result: result),
        ),
      );

      // When user returns, clear input and update header
      if (mounted) {
        setState(() {
          _controller.clear();
          _headerText = "Ready to go again?";
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tiebreaker AI'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            const Icon(Icons.balance, size: 80, color: Colors.deepPurple),
            const SizedBox(height: 24),
            Text(
              _headerText,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Describe your dilemma and let AI provide a structured analysis to help you choose.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _controller,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'e.g., Should I move to a new city for a higher-paying job or stay near my family?',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                labelText: 'Enter your decision',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 32),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(
                    onPressed: _handleAnalyze,
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text('Analyze Decision'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(60),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}