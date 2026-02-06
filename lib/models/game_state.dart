class GameState {
  int money = 70;
  int health = 70;
  int happiness = 70;
  int safety = 70;

  int stageIndex = 0;

  void applyDelta({int money = 0, int health = 0, int happiness = 0, int safety = 0}) {
    this.money = (this.money + money).clamp(0, 100);
    this.health = (this.health + health).clamp(0, 100);
    this.happiness = (this.happiness + happiness).clamp(0, 100);
    this.safety = (this.safety + safety).clamp(0, 100);
  }

  bool get isGameOver => money == 0 || health == 0 || happiness == 0 || safety == 0;
}
