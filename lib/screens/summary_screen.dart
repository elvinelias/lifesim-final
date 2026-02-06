import 'package:flutter/material.dart';
import '../models/stage.dart';

class SummaryScreen extends StatelessWidget {
  final Stage stage;
  final String resultText;
  final bool isGameOver;
  final VoidCallback onContinue;

  const SummaryScreen({
    super.key,
    required this.stage,
    required this.resultText,
    required this.isGameOver,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stage Summary')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(resultText, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(stage.insuranceTipTitle,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(stage.insuranceTipBody),
                  ],
                ),
              ),
            ),
            const Spacer(),
            FilledButton(
              onPressed: isGameOver ? () => Navigator.popUntil(context, (r) => r.isFirst) : onContinue,
              child: Text(isGameOver ? 'Game Over — Back to Home' : 'Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
