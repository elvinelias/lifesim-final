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
        log: c.resultText,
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
            Navigator.pop(context); 
            setState(() {
              if (!state.isGameOver) {
                state.stageIndex++;
              }
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (state.stageIndex >= stages.length) {
      return const Scaffold(body: Center(child: Text('Victory! Real World Ready ✅')));
    }

    final stage = stages[state.stageIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7), // Light grey background
      body: Column(
        children: [
          // 1. STATS HEADER (BitLife Style)
          Container(
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
            color: Colors.indigo,
            child: Column(
              children: [
                _buildStatBar("Bank", state.money, Colors.yellowAccent),
                _buildStatBar("Health", state.health, Colors.redAccent),
                _buildStatBar("Happiness", state.happiness, Colors.greenAccent),
              ],
            ),
          ),

          // 2. TIMELINE FEED
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.timeline.length,
              itemBuilder: (context, index) => Card(
                elevation: 0,
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: ListTile(
                  leading: const Icon(Icons.history, color: Colors.indigo),
                  title: Text(state.timeline[index]),
                ),
              ),
            ),
          ),

          // 3. ACTION DRAWER
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(stage.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(stage.prompt, style: const TextStyle(fontSize: 16, color: Colors.black54)),
                const SizedBox(height: 20),

                // BONUS BUTTON
                if (!state.consultedPro)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.support_agent),
                      label: const Text("Consult an Insurance Pro (+Bonus)"),
                      onPressed: () => setState(() => state.consultProfessional()),
                    ),
                  ),

                // CHOICE BUTTONS
                ...stage.choices.map((c) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: FilledButton(
                    onPressed: () => pickChoice(c),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(c.text),
                  ),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBar(String label, int value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 80, child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: value / 100,
                backgroundColor: Colors.white24,
                color: color,
                minHeight: 8,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text("$value%", style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}