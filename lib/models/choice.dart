class Choice {
  final String text;
  final String resultText;
  final int money;
  final int health;
  final int happiness;
  final int safety;
  final String? policyTag; // New: Tracks which insurance you bought

  const Choice({
    required this.text,
    required this.resultText,
    this.money = 0,
    this.health = 0,
    this.happiness = 0,
    this.safety = 0,
    this.policyTag,
  });
}