class GameState {
  int money = 70;
  int health = 70;
  int happiness = 70;
  int safety = 70;
  int stageIndex = 0;
  bool consultedPro = false;

  // The "Life Log" / Timeline Feed
  List<String> timeline = ["Started your financial journey."];

  void applyDelta({
    int money = 0, 
    int health = 0, 
    int happiness = 0, 
    int safety = 0, 
    String? log
  }) {
    this.money = (this.money + money).clamp(0, 100);
    this.health = (this.health + health).clamp(0, 100);
    this.happiness = (this.happiness + happiness).clamp(0, 100);
    this.safety = (this.safety + safety).clamp(0, 100);
    
    if (log != null) {
      timeline.insert(0, log); // Inserts newest event at the top
    }
  }

  // DECA Bonus: Logic for professional consultation
  void consultProfessional() {
    if (!consultedPro) {
      applyDelta(
        safety: 20, 
        happiness: 10, 
        log: "Consulted an agent: Gained professional insight!"
      );
      consultedPro = true;
    }
  }

  // End game if you run out of money or health
  bool get isGameOver => money <= 0 || health <= 0;
}