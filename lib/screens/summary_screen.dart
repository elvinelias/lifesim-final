import 'package:flutter/material.dart';
import '../models/game_state.dart';

class SummaryScreen extends StatelessWidget {
  final GameState state;
  const SummaryScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    String grade = state.getGrade();
    Color gradeColor = grade == "A+" ? Colors.green : (grade == "F" ? Colors.red : Colors.orange);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Life Report"), automaticallyImplyLeading: false),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("FINANCIAL READINESS SCORE", style: TextStyle(letterSpacing: 2, color: Colors.grey)),
            const SizedBox(height: 20),
            Text(grade, style: TextStyle(fontSize: 100, fontWeight: FontWeight.bold, color: gradeColor)),
            const SizedBox(height: 10),
            Text(
              grade == "F" ? "You are at high risk." : "You are Real World Ready!",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 40),
            _SummaryRow("Final Wealth", "\$${state.money}"),
            _SummaryRow("Safety Score", "${state.safety}/100"),
            _SummaryRow("Policies Owned", "${state.activePolicies.length}"),
            const Spacer(),
            FilledButton(
              onPressed: () {
                // Return to home / restart
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text("Play Again"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 18)),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}