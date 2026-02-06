import 'package:flutter/material.dart';
import '../data/stages.dart';
import '../models/game_state.dart';
import '../models/choice.dart';
import 'summary_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final GameState state = GameState();

  void pickChoice(Choice c) {
    setState(() {
      state.applyDelta(
        money: c.money,
        health: c.health,
        happiness: c.happiness,
        safety: c.safety,
      );
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SummaryScreen(
          stage: stages[state.stageIndex],
          resultText: c.resultText,
          isGameOver: state.isGameOver,
          onContinue: () {
            Navigator.pop(context); // close summary
            setState(() {
              if (!state.isGameOver) state.stageIndex++;
            });
            if (!state.isGameOver && state.stageIndex >= stages.length) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('You completed the MVP! Add more stages next.')),
              );
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (state.stageIndex >= stages.length) {
      return Scaffold(
        appBar: AppBar(title: const Text('LifeSim')),
        body: const Center(child: Text('MVP complete ✅')),
      );
    }

    final stage = stages[state.stageIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('LifeSim')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(stage.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(stage.prompt),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _StatChip('💰', state.money),
                _StatChip('❤️', state.health),
                _StatChip('😄', state.happiness),
                _StatChip('🛡️', state.safety),
              ],
            ),
            const SizedBox(height: 18),
            ...stage.choices.map((c) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: FilledButton(
                onPressed: () => pickChoice(c),
                child: Text(c.text),
              ),
            )),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String emoji;
  final int value;
  const _StatChip(this.emoji, this.value);

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text('$emoji $value'));
  }
}
