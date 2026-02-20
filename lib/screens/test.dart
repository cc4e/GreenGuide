import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildButton(
              context,
              title: 'كيف أشارك في أسبوع الاستدامة؟',
              color: const Color(0xFF4F772D),
              description:
                  'يمكنك المشاركة من خلال حضور الفعاليات، الالتزام بالسلوكيات البيئية داخل الكلية، والمساهمة في نشر الوعي بين زملائك.',
              hasCampaign: true,
            ),
            const SizedBox(height: 16),
            _buildButton(
              context,
              title: 'حملات التشجير',
              color: const Color(0xFF6A994E),
              description:
                  'حملات التشجير تهدف إلى زيادة المساحات الخضراء داخل الحرم الجامعي وتحسين جودة البيئة.',
              hasCampaign: false,
            ),
            const SizedBox(height: 16),
            _buildButton(
              context,
              title: 'حملات التطوع',
              color: const Color(0xFF8BB174),
              description:
                  'التطوع البيئي يشمل المشاركة في حملات النظافة، التنظيم، والتوعية البيئية.',
              hasCampaign: false,
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 AppBar (نفس الرئيسية)
  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF9BE15D),
      elevation: 0,
      centerTitle: true,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text(
            'المعلومات والأخبار',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          ),
          SizedBox(width: 8),
          Icon(Icons.eco, color: Colors.black),
        ],
      ),
    );
  }

  // 🔹 زر الصفحة الرئيسية
  Widget _buildButton(
    BuildContext context, {
    required String title,
    required Color color,
    required String description,
    required bool hasCampaign,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: () => _showBottomSheet(context, title, description, hasCampaign),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Bottom Sheet
  void _showBottomSheet(
    BuildContext context,
    String title,
    String description,
    bool hasCampaign,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Container(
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
              Directionality(
                textDirection: TextDirection.rtl,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Text(
                      description,
                      style: const TextStyle(fontSize: 16, height: 1.6),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: hasCampaign
                        ? const Color(0xFF4F772D)
                        : Colors.grey,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    _showStatusDialog(context, hasCampaign);
                  },
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Text(
                      hasCampaign ? 'سجّل الآن' : 'لا توجد حملات حاليًا',
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // 🔹 Dialog الحالة
  void _showStatusDialog(BuildContext context, bool hasCampaign) {
    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text(hasCampaign ? 'تم استلام طلبك' : 'تنويه'),
          content: Text(
            hasCampaign
                ? 'تم تسجيل اهتمامك بالمشاركة، سيتم التواصل معك قريبًا 🌱'
                : 'لا توجد حملات متاحة حاليًا.\nسيتم إعلامك عند توفر فرص جديدة.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('حسنًا'),
            ),
          ],
        ),
      ),
    );
  }
}
