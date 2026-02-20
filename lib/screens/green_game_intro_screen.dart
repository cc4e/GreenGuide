// ignore_for_file: deprecated_member_use

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:greenguide/game/green_game_screen.dart';
import '../services/game_score_service.dart';
import '../screens/home_screen.dart';

class GreenGameScreen extends StatefulWidget {
  const GreenGameScreen({super.key});

  @override
  State<GreenGameScreen> createState() => _GreenGameScreenState();
}

class _GreenGameScreenState extends State<GreenGameScreen> {
  int highScore = 0;

  @override
  void initState() {
    super.initState();
    _loadHighScore();
  }

  Future<void> _loadHighScore() async {
    final score = await GameScoreService.getHighScore();
    setState(() => highScore = score);
  }

  void _showHowToPlay() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (_) => const _HowToPlaySheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          children: [
            const BackgroundBlobs(),

            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Spacer(),
                        const Text(
                          "Green Game",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),

                    const SizedBox(height: 24),

                    _Glass(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 40,

                          horizontal: MediaQuery.of(context).size.width * 0.3,
                        ),
                        child: Column(
                          children: [
                            Text(
                              "أعلى نتيجة",
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "$highScore",
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    Image.asset(
                      "images/GreenGuide_Icon.png",
                      height: 280,
                      fit: BoxFit.contain,
                    ),

                    const SizedBox(height: 32),

                    const Text(
                      "تعلّم فرز النفايات لحماية البيئة ",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 50),

                    ElevatedButton.icon(
                      icon: const Icon(Icons.play_arrow),
                      label: const Text(
                        "ابدأ اللعب",
                        style: TextStyle.new(fontSize: 20),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          20,
                          225,
                          112,
                        ),
                        minimumSize: const Size(double.infinity, 56),
                        shape: const StadiumBorder(),
                      ),
                      onPressed: () async {
                        final result = await Navigator.push<int>(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const GreenGameScreens(),
                          ),
                        );

                        if (result != null) {
                          await GameScoreService.updateHighScore(result);
                          _loadHighScore();
                        }
                      },
                    ),

                    const SizedBox(height: 16),

                    OutlinedButton(
                      onPressed: _showHowToPlay,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 56),
                        shape: const StadiumBorder(),
                      ),
                      child: const Text("كيفية اللعب"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HowToPlaySheet extends StatelessWidget {
  const _HowToPlaySheet();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              "كيفية اللعب",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              "• حرّك الحاوية في كل الاتجاهات",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "• اجمع النفايات الصحيحة فقط",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "• الأزرق للورق، الأخضر للنفايات العضوية، والأصفر للبلاستيك والمعادن.",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "• كل تجميع صحيح يزيد نقاطك",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "• كل 45 نقطة يتغير نوع الحاوية",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "• لديك 3 محاولات فقط",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              "الهدف: تعلّم فرز النفايات وحماية البيئة 🌱",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class _Glass extends StatelessWidget {
  final Widget child;

  const _Glass({required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 184, 241, 124).withOpacity(.6),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white54),
          ),
          child: child,
        ),
      ),
    );
  }
}
