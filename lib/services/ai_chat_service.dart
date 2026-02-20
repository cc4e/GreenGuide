// import 'dart:convert';
// import 'package:http/http.dart' as http;

// class AiChatService {
//   static const String _baseUrl = 'http://10.0.2.2:8000';

//   static Future<String> askDrGreen(String question) async {
//     final response = await http.post(
//       Uri.parse('$_baseUrl/ask'),
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({"text": question}),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return data['answer'];
//     } else {
//       return 'حدث خطأ، حاول مرة أخرى 🌱';
//     }
//   }
// }
