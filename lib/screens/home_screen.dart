import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:greenguide/services/daily_advice_service.dart';
import 'about_screen.dart';
import 'green_game_intro_screen.dart';
import 'talk_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const BackgroundBlobs(),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Header(),
                  const SizedBox(height: 24),
                  const _DailyTipCard(),
                  const SizedBox(height: 32),

                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 260,
                          child: _ActionCard(
                            title: "Ask\nDr.Green",
                            subtitle: "Get eco tips",
                            icon: Icons.smart_toy_outlined,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const GreenChatScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _ActionCard(
                          title: "Play\nGreen Game",
                          subtitle: "Learn waste sorting",
                          icon: Icons.sports_esports,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const GreenGameScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: 170,
                    child: _ActionCard(
                      title: "Events",
                      subtitle: "About Events",
                      icon: Icons.info_outline,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AboutScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          "Hello there ",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        CircleAvatar(
          backgroundColor: Color.fromARGB(179, 240, 239, 239),
          child: Icon(Icons.notifications),
        ),
      ],
    );
  }
}

/* ---------------- DAILY TIP ---------------- */

class _DailyTipCard extends StatefulWidget {
  const _DailyTipCard();

  @override
  State<_DailyTipCard> createState() => _DailyTipCardState();
}

class _DailyTipCardState extends State<_DailyTipCard> {
  late Future<String> tip;

  @override
  void initState() {
    super.initState();
    tip = DailyAdviceService.getTodayAdvice();
  }

  //  Get another tip
  void reloadTip() {
    setState(() {
      tip = DailyAdviceService.getRandomAdvice();
    });
  }

  @override
  Widget build(BuildContext context) {
    return _Glass(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Chip(label: Text("Daily Tip")),
            const SizedBox(height: 12),

            FutureBuilder<String>(
              future: tip,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const CircularProgressIndicator();
                }

                return Directionality(
                  textDirection: TextDirection.rtl,
                  child: Text(
                    snapshot.data!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: reloadTip,
                style: ElevatedButton.styleFrom(
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: const Color.fromARGB(255, 0, 255, 149),
                ),
                child: const Text("Get another tip"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------------- ACTION CARD ---------------- */

class _ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: _Glass(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 32),
              const SizedBox(height: 40),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(subtitle),
            ],
          ),
        ),
      ),
    );
  }
}

/* ---------------- GLASS ---------------- */

class _Glass extends StatelessWidget {
  final Widget child;

  const _Glass({required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 236, 235, 235).withOpacity(.6),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white54),
          ),
          child: child,
        ),
      ),
    );
  }
}

/* ---------------- BACKGROUND ---------------- */

class BackgroundBlobs extends StatelessWidget {
  const BackgroundBlobs();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topLeft,
            radius: 2.3,
            colors: [
              Color.fromARGB(255, 89, 189, 124),
              Color.fromRGBO(219, 220, 218, 1),
              Color.fromARGB(255, 43, 131, 53),
            ],
          ),
        ),
      ),
    );
  }
}
