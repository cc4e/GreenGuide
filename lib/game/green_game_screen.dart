import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

enum WasteType { paper, organic, plastic, hazard }

class FallingItem {
  double x;
  double y;
  double speed;
  String emoji;
  WasteType type;

  FallingItem({
    required this.x,
    required this.y,
    required this.speed,
    required this.emoji,
    required this.type,
  });
}

class GreenGameScreens extends StatefulWidget {
  const GreenGameScreens({super.key});

  @override
  State<GreenGameScreens> createState() => _GreenGameScreenState();
}

class _GreenGameScreenState extends State<GreenGameScreens>
    with SingleTickerProviderStateMixin {
  int score = 0;
  int lives = 3;

  double binX = 0;
  double binY = 0;
  final double binWidth = 50;
  final double binHeight = 50;

  WasteType currentBinType = WasteType.paper;
  String binImage = "images/paper-container.png";
  String binLabel = 'ورق';

  final List<FallingItem> items = [];
  final double itemSize = 30;

  late Ticker _ticker;
  final Random _random = Random();

  int frameCount = 0;
  bool isGameOver = false;

  final paperEmojis = [
    '📄',
    '📃',
    '📜',
    '📘',
    '📕',
    '📗',
    '📰',
    '📓',
    '📊',
    '🧾',
    '🗒️',
    '🗓️',
    '📑',
    '📉',
    '📄',
    '📈',
    '📆',
    '🗞️',
    '📖',
  ];
  final organicEmojis = [
    '🍎',
    '🍌',
    '🍉',
    '🍓',
    '🍇',
    '🥦',
    '🥕',
    '🌽',
    '🥬',
    '🍞',
    '🍚',
    '🍰',
    '🍔',
    '🍕',
    '🥔',
    '🍅',
    '🍪',
    '🥐',
    '🫛',
    '🍗',
  ];
  final plasticEmojis = ['🧴', '🥤', '🛍️'];
  final hazardEmojis = ['💣', '🔥'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ticker = createTicker(_gameLoop);
      _ticker.start();
    });
  }

  void _gameLoop(Duration _) {
    if (isGameOver) return;

    setState(() {
      frameCount++;

      if (frameCount % 30 == 0) _addNewItem();

      for (var item in items) {
        item.y += item.speed;
      }

      _checkCollisions();

      items.removeWhere(
        (item) => item.y > MediaQuery.of(context).size.height + 50,
      );
    });
  }

  void _addNewItem() {
    final screenWidth = MediaQuery.of(context).size.width;
    final roll = _random.nextInt(100);

    WasteType type;
    String emoji;

    if (roll < 30) {
      type = WasteType.paper;
      emoji = paperEmojis[_random.nextInt(paperEmojis.length)];
    } else if (roll < 60) {
      type = WasteType.organic;
      emoji = organicEmojis[_random.nextInt(organicEmojis.length)];
    } else if (roll < 85) {
      type = WasteType.plastic;
      emoji = plasticEmojis[_random.nextInt(plasticEmojis.length)];
    } else {
      type = WasteType.hazard;
      emoji = hazardEmojis[_random.nextInt(hazardEmojis.length)];
    }

    items.add(
      FallingItem(
        x: _random.nextDouble() * (screenWidth - itemSize),
        y: -60,
        speed: 2 + _random.nextDouble() * 3,
        emoji: emoji,
        type: type,
      ),
    );
  }

  void _checkCollisions() {
    final binRect = Rect.fromLTWH(binX, binY, binWidth, binHeight);

    items.removeWhere((item) {
      final itemRect = Rect.fromLTWH(item.x, item.y, itemSize, itemSize);

      if (binRect.overlaps(itemRect)) {
        if (item.type == currentBinType && item.type != WasteType.hazard) {
          score++;
          _checkLevelUp();
        } else {
          lives--;
          if (lives <= 0) _gameOver();
        }
        return true;
      }
      return false;
    });
  }

  void _checkLevelUp() {
    if (score == 20) {
      _changeBin(WasteType.organic, "images/organic-container.png", "عضوية");
    } else if (score == 40) {
      _changeBin(WasteType.plastic, "images/Plastic-container.png", "بلاستك");
    } else if (score == 80) {
      _changeBin(WasteType.paper, "images/paper-container.png", 'ورق');
    } else if (score == 120) {
      _changeBin(WasteType.organic, "images/organic-container.png", "عضوية");
    } else if (score == 200) {
      _changeBin(WasteType.plastic, "images/Plastic-container.png", "بلاستك");
    }
  }

  void _changeBin(WasteType type, String image, String label) {
    currentBinType = type;
    binImage = image;
    binLabel = label;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("الحاوية الآن مخصصة لنفايات $label")),
    );
  }

  void _gameOver() {
    isGameOver = true;
    _ticker.stop();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('انتهت اللعبة'),
        content: Text('نقاطك: $score'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _restartGame();
            },
            child: const Text('إعادة اللعب'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context, score);
            },
            child: const Text('خروج'),
          ),
        ],
      ),
    );
  }

  void _restartGame() {
    setState(() {
      score = 0;
      lives = 3;
      items.clear();
      isGameOver = false;
      frameCount = 0;
      currentBinType = WasteType.paper;
      binImage = "images/paper-container.png";
      binLabel = "ورق";
      _ticker.start();
    });
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;

    if (binX == 0 && binY == 0) {
      binX = (screen.width - binWidth) / 2;
      binY = screen.height - binHeight - 160;
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Green Game")),
      body: Column(
        children: [
          _topInfo(),
          Expanded(
            child: GestureDetector(
              onPanUpdate: (d) {
                setState(() {
                  binX = (binX + d.delta.dx).clamp(0, screen.width - binWidth);
                  binY = (binY + d.delta.dy).clamp(
                    0,
                    screen.height - binHeight - 160,
                  );
                });
              },
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Container(color: Colors.green.shade50),
                  ),
                  for (var item in items)
                    Positioned(
                      top: item.y,
                      left: item.x,
                      child: Text(
                        item.emoji,
                        style: const TextStyle(fontSize: 32),
                      ),
                    ),
                  Positioned(top: binY, left: binX, child: _bin()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _topInfo() => Padding(
    padding: const EdgeInsets.all(12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [_chip("🎯", score), _chip("❤️", lives)],
    ),
  );

  Widget _chip(String icon, int value) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      children: [Text(icon), const SizedBox(width: 6), Text("$value")],
    ),
  );

  Widget _bin() => Image.asset(binImage, width: binWidth, height: binHeight);
}
