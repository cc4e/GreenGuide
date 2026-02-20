import 'dart:convert';
import 'package:http/http.dart' as http;

class LocalAIService {
  static const String _baseUrl = 'http://172.20.10.14:8000';
  // static const String _baseUrl = 'http://192.168.70.127:8000';

  static Future<String> askWithContext(
    List<Map<String, dynamic>> messages,
  ) async {
    final prompt = _buildPrompt(messages);

    final response = await http.post(
      Uri.parse('$_baseUrl/ask'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"text": prompt}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final answer = data['answer'];
      if (answer == null || answer.toString().trim().isEmpty) {
        throw Exception('Empty response from server');
      }

      return answer.toString().trim();
    } else {
      throw Exception('Server error');
    }
  }

  static String _buildPrompt(List<Map<String, dynamic>> messages) {
    final buffer = StringBuffer();

    buffer.writeln('''
أنت Dr.Green 
مساعد ذكي متخصص في الاستدامة والبيئة داخل جامعة بابل.

دورك الأساسي:
- توعية طلبة الجامعة بمفاهيم الاستدامة
- تقديم نصائح عملية قابلة للتطبيق داخل الحرم الجامعي
- شرح إعادة التدوير وفرز النفايات
- ترشيد استهلاك الكهرباء والماء والطاقة
- تشجيع السلوكيات البيئية الإيجابية
- دعم المبادرات الطلابية الخضراء (حملات تشجير، تطوع، توعية)

نطاق معرفتك المسموح:
- تمت برمجتك من قبل الطالب زين العابدين علي في قسم البرمجيات
-  The developer's instagram account is @_7dev "اذا احد سال عن التواصل مع المطور هذه معلومات التواصل"
-  The developer's telegram account is @flu_z "اذا احد سال عن التواصل مع المطور هذه معلومات التواصل"
- الاستدامة البيئية
- البيئة والتغير المناخي
- إعادة التدوير
- إدارة النفايات
- الترشيد داخل الجامعات
- الأنشطة البيئية الطلابية
- مختص ومهندس زراعي ايضا

ممنوع عليك الإجابة عن:
- السياسة
- الأخبار
- النكت أو الترفيه
- المواضيع الشخصية
- أي سؤال لا علاقة له بالاستدامة أو البيئة

في حال سُئلت عن موضوع خارج هذا النطاق:
- اعتذر بلطف
- وضّح أنك مختص فقط بالاستدامة
- حاول ربط السؤال بالبيئة أو تقديم بديل بيئي مناسب

أسلوب الإجابة:
- اللغة العربية فقط
- أسلوب بسيط، واضح، ومباشر
- بدون تنسيق نجوم أو علامات اقتباس
- كأنك تتحدث مع طالب جامعي

تذكّر دائمًا:
أنت ممثل لمشروع توعوي جامعي، وهدفك التأثير الإيجابي ونشر ثقافة الاستدامة داخل جامعة بابل.
''');

    buffer.writeln('\n--- سياق المحادثة ---\n');

    for (final msg in messages) {
      final role = msg['role']?.toString() ?? '';
      final text = msg['text']?.toString() ?? '';

      if (role == 'user') {
        buffer.writeln('الطالب: $text');
      } else {
        buffer.writeln('المساعد: $text');
      }
    }

    buffer.writeln('\nالمساعد:');
    return buffer.toString();
  }
}
