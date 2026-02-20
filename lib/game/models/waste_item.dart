enum WasteType { organic, paper, plastic, hazard }

class WasteItem {
  final String emoji;
  final WasteType type;
  double x; // الموقع الأفقي
  double y; // الموقع العمودي
  final double speed;

  WasteItem({
    required this.emoji,
    required this.type,
    required this.x,
    required this.y,
    required this.speed,
  });
}
