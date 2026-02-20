// ignore_for_file: unused_element

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:greenguide/screens/home_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  final bool sustainabilityRegistrationOpen = false;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F8F7),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: const BackButton(color: Color(0xFF1B4332)),
          centerTitle: true,
          title: const Text(
            "شارك معنا",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 26,
            ),
          ),
        ),

        body: Stack(
          children: [
            const BackgroundBlobs(),

            ListView(
              padding: const EdgeInsets.all(24),
              children: [
                _glass(
                  child: const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      "مهمتنا: تمكين الطلبة لبناء مستقبل مستدام من خلال العمل الجماعي والخيارات الذكية داخل الجامعة.",
                      style: TextStyle(fontSize: 22, height: 1.6),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                _eventCard(),

                const SizedBox(height: 32),

                _button(context, "كيف أشارك؟", () {
                  showBottomSheet(
                    context,
                    "كيفية المشاركة",
                    "• حضور فعاليات أسبوع الاستدامة\n• الالتزام بالسلوكيات البيئية داخل الكلية\n• نشر الوعي بين زملائك\n\nمعًا نصنع فرقًا 🌱",
                    sustainabilityRegistrationOpen,
                    "https://example.com",
                  );
                }),

                const SizedBox(height: 20),

                _button(context, "حملات التشجير", () {
                  showBottomSheet(
                    context,
                    "حملات التشجير",
                    "حملات التشجير تهدف إلى زيادة المساحات الخضراء داخل الحرم الجامعي وتحسين جودة البيئة.",
                    false,
                    "",
                  );
                }),

                const SizedBox(height: 20),

                _button(context, "حملات التطوع", () {
                  showBottomSheet(
                    context,
                    "حملات التطوع",
                    "التطوع البيئي يشمل المشاركة في حملات النظافة، التنظيم، والتوعية البيئية.",
                    false,
                    "",
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ================= EVENT CARD =================

  Widget _eventCard() => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF1B4332), Color(0xFF2D6A50)],
      ),
      borderRadius: BorderRadius.circular(24),
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("حدث قادم", style: TextStyle(color: Colors.white70, fontSize: 16)),
        SizedBox(height: 10),
        Text(
          "أسبوع الاستدامة",
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),
        Text(
          "11 – 18 فبراير",
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      ],
    ),
  );

  // ================= BUTTON =================

  Widget _button(BuildContext context, String title, VoidCallback onTap) =>
      SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1B4332),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: const StadiumBorder(),
          ),
          onPressed: onTap,
          child: Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      );

  Widget _glass({required Widget child}) => ClipRRect(
    borderRadius: BorderRadius.circular(24),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.7),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white54),
        ),
        child: child,
      ),
    ),
  );
}

void showBottomSheet(
  BuildContext context,
  String title,
  String description,
  bool isOpen,
  String link,
) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.all(24),
        height: MediaQuery.of(context).size.height * 0.55,
        decoration: const BoxDecoration(
          color: Color(0xFFECF4E6),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  description,
                  style: const TextStyle(fontSize: 16, height: 1.6),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isOpen
                      ? const Color(0xFF4F772D)
                      : Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: isOpen
                    ? () async {
                        Navigator.pop(context);
                        if (link.isNotEmpty) {
                          launchUrl(Uri.parse(link));
                        }
                      }
                    : null,
                child: Text(isOpen ? "سجّل الآن" : "لا توجد حملات حاليًا"),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
