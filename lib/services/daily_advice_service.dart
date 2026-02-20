import 'package:shared_preferences/shared_preferences.dart';
import 'local_ai_service.dart';

class DailyAdviceService {
  static const String _adviceKey = 'daily_advice';
  static const String _dateKey = 'advice_date';

  static Future<String> getTodayAdvice() async {
    final prefs = await SharedPreferences.getInstance();

    final today = DateTime.now().toIso8601String().substring(0, 10);

    final savedDate = prefs.getString(_dateKey);
    final savedAdvice = prefs.getString(_adviceKey);

    if (savedDate == today && savedAdvice != null) {
      return savedAdvice;
    }

    try {
      final advice = await LocalAIService.askWithContext([
        {
          'role': 'user',
          'text': '''
أنت Dr.Green، مساعد ذكي للاستدامة داخل جامعة بابل.

مهمتك:
إعطاء نصيحة يومية قصيرة لطلبة الجامعة حول الاستدامة البيئية داخل الحرم الجامعي.

الشروط الصارمة:
- بدون أي مقدمة أو ترحيب
- بدون كلمات مثل (بالطبع، إليك، نصيحتي هي)
- بدون نقاط تعداد أو نجوم أو علامات اقتباس
- بدون إيموجي
- سطر واحد أو سطرين كحد أقصى
- لغة عربية بسيطة، مباشرة، وعملية
- النص سيُعرض مباشرة داخل واجهة تطبيق
- ركّز على سلوك واحد واضح يمكن تطبيقه اليوم

أعطِ النصيحة فقط دون أي شرح إضافي.
''',
        },
      ]);

      await prefs.setString(_adviceKey, advice);
      await prefs.setString(_dateKey, today);

      return advice;
    } catch (e) {
      return "إطفاء الأجهزة غير المستخدمة يقلل استهلاك الطاقة داخل الكلية.\n"
          "الالتزام بسلوك بسيط اليوم يحافظ على مواردنا البيئية.";
    }
  }

  static Future<String> getRandomAdvice() async {
    try {
      final advice = await LocalAIService.askWithContext([
        {
          'role': 'user',
          'text': '''
أنت Dr.Green، مساعد ذكي للاستدامة داخل جامعة بابل.

مهمتك:
إعطاء نصيحة قصيرة لطلبة الجامعة حول الاستدامة البيئية داخل الحرم الجامعي و ان تكون النصيحة مبتكرة ومختلفة.

الشروط الصارمة:
- بدون أي مقدمة أو ترحيب
- بدون كلمات مثل (بالطبع، إليك، نصيحتي هي)
- بدون نقاط تعداد أو نجوم أو علامات اقتباس
- بدون إيموجي
- سطر واحد أو سطرين كحد أقصى
- لغة عربية بسيطة، مباشرة، وعملية
- النص سيُعرض مباشرة داخل واجهة تطبيق
- ركّز على سلوك واحد واضح يمكن تطبيقه الآن

أعطِ النصيحة فقط دون أي شرح إضافي.
''',
        },
      ]);

      return advice;
    } catch (e) {
      return "استخدم قارورة ماء قابلة لإعادة التعبئة بدل شراء البلاستيك يوميًا.";
    }
  }
}
