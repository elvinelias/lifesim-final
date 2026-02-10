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
      // 1. Apply Choice
      state.applyDelta(
        money: c.money,
        health: c.health,
        happiness: c.happiness,
        safety: c.safety,
        log: c.resultText,
        policyAdded: c.policyTag,
      );

      // 2. Trigger Random Event (RNG)
      String? disaster = state.triggerRandomEvent();
      
      // 3. Show Result
      _showResultDialog(c.resultText, disaster);
    });
  }

  void _showResultDialog(String result, String? disaster) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(disaster != null ? "⚠️ Life Happens!" : "Result"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(result),
            if (disaster != null) ...[
              const Divider(height: 20),
              Text("...And then out of nowhere:", style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(state.timeline[0]), // The disaster log is always at top
            ]
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              if (state.isGameOver) {
                _goToSummary();
              } else {
                setState(() => state.stageIndex++);
                if (state.stageIndex >= stages.length) _goToSummary();
              }
            },
            child: const Text("Next Stage"),
          )
        ],
      ),
    );
  }

  void _goToSummary() {
    Navigator.pushReplacement(
      context, 
      MaterialPageRoute(builder: (_) => SummaryScreen(state: state))
    );
  }

  @override
  Widget build(BuildContext context) {
    if (state.stageIndex >= stages.length) return const SizedBox();
    final stage = stages[state.stageIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      body: Column(
        children: [
          // HEADER WITH GRADIENT
          Container(
            padding: const EdgeInsets.only(top: 60, bottom: 25, left: 20, right: 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("LifeSim", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
                      child: Text("Age: ${18 + (state.stageIndex * 2)}", style: const TextStyle(color: Colors.white)),
                    )
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    _StatsCard(icon: Icons.savings, value: "\$${state.money}", label: "Wealth"),
                    const SizedBox(width: 10),
                    _StatsCard(icon: Icons.favorite, value: "${state.health}%", label: "Health"),
                    const SizedBox(width: 10),
                    _StatsCard(icon: Icons.shield, value: "${state.safety}%", label: "Safety"),
                  ],
                ),
              ],
            ),
          ),

          // TIMELINE
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: state.timeline.length,
              itemBuilder: (context, index) {
                final isNew = index == 0;
                return Opacity(
                  opacity: isNew ? 1.0 : 0.6,
                  child: Card(
                    elevation: isNew ? 4 : 0,
                    margin: const EdgeInsets.only(bottom: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: Icon(
                        isNew ? Icons.new_releases : Icons.history, 
                        color: isNew ? Colors.blue : Colors.grey
                      ),
                      title: Text(state.timeline[index]),
                    ),
                  ),
                );
              },
            ),
          ),

          // ACTION DRAWER
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -5))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(stage.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
                const SizedBox(height: 8),
                Text(stage.prompt, style: const TextStyle(fontSize: 16, color: Colors.black54)),
                const SizedBox(height: 20),
                
                // AGENT BONUS
                if (!state.consultedPro)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.support_agent),
                      label: const Text("Call Agent (+Bonus)"),
                      onPressed: () => setState(() => state.consultProfessional()),
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(16)),
                    ),
                  ),

                ...stage.choices.map((c) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ElevatedButton(
                    onPressed: () => pickChoice(c),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo[50],
                      foregroundColor: Colors.indigo,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(c.text, style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                )),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatsCard({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(15)),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(height: 5),
            Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
          ],
        ),
      ),
    );
  }
}