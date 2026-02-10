import 'dart:math';

class GameState {
  int money = 1000; // Increased starting money
  int health = 80;
  int happiness = 80;
  int safety = 50;
  int stageIndex = 0;
  bool consultedPro = false;
  
  // TRACKING
  Set<String> activePolicies = {}; 
  List<String> timeline = ["Born into the world. Good luck!"];

  // CORE LOGIC
  void applyDelta({
    int money = 0, 
    int health = 0, 
    int happiness = 0, 
    int safety = 0, 
    String? log,
    String? policyAdded,
  }) {
    this.money = (this.money + money).clamp(0, 10000);
    this.health = (this.health + health).clamp(0, 100);
    this.happiness = (this.happiness + happiness).clamp(0, 100);
    this.safety = (this.safety + safety).clamp(0, 100);
    
    if (policyAdded != null) {
      activePolicies.add(policyAdded);
    }

    if (log != null) {
      timeline.insert(0, log);
    }
  }

  // RANDOM EVENT GENERATOR (RNG)
  String? triggerRandomEvent() {
    final rng = Random();
    // 30% chance of a bad event happening each turn
    if (rng.nextInt(100) < 30) { 
      return _generateDisaster();
    }
    return null;
  }

  String _generateDisaster() {
    final rng = Random();
    int type = rng.nextInt(3); // 0 = Health, 1 = Car, 2 = Theft

    if (type == 0) {
      if (activePolicies.contains("Health")) {
        applyDelta(money: -50, log: "🤒 Flu outbreak. Copay was only \$50.");
        return "Sick (Insured)";
      } else {
        applyDelta(money: -500, health: -10, log: "🤒 Flu outbreak. No insurance. Paid \$500.");
        return "Sick (Uninsured)";
      }
    } else if (type == 1) {
      if (activePolicies.contains("Auto")) {
        applyDelta(money: -100, log: "🚗 Fender bender! Deductible was \$100.");
        return "Crash (Insured)";
      } else {
        applyDelta(money: -1500, happiness: -20, log: "🚗 Fender bender! You owe \$1,500.");
        return "Crash (Uninsured)";
      }
    } else {
      if (activePolicies.contains("Renters") || activePolicies.contains("Home")) {
        applyDelta(log: "💻 Laptop stolen! Insurance covered it.");
        return "Theft (Insured)";
      } else {
        applyDelta(money: -1200, happiness: -15, log: "💻 Laptop stolen! Cost you \$1,200.");
        return "Theft (Uninsured)";
      }
    }
  }

  // DECA BONUS
  void consultProfessional() {
    if (!consultedPro) {
      applyDelta(safety: 25, happiness: 5, log: "📞 Spoke to an Agent. You feel confident!");
      consultedPro = true;
    }
  }

  bool get isGameOver => money <= 0 || health <= 0;
  
  // GRADING SYSTEM
  String getGrade() {
    // Simple formula: Wealth/100 + Safety + Happiness
    int score = (money ~/ 100) + safety + happiness;
    if (score > 250) return "A+";
    if (score > 200) return "B";
    if (score > 150) return "C";
    return "F";
  }
}