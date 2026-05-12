import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Load sensitive values from build-time definitions instead of storing them in source.
  // Use flutter run/build with --dart-define=API_KEY=... --dart-define=BASE_URL=...
  static const String _apiKey = String.fromEnvironment('API_KEY', defaultValue: '');

  // Using gemini-3-flash-preview with v1beta as requested
  static const String _baseUrl =
      String.fromEnvironment('BASE_URL', defaultValue: '');

  Future<String> getChatResponse(String prompt) async {
    if (_apiKey.isEmpty || _baseUrl.isEmpty) {
      return 'Configuration Error: API key or base URL is missing.';
    }
    try {
      final url = Uri.parse('$_baseUrl?key=$_apiKey');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": "الرجاء الرد باللغة العربية فقط: $prompt"},
              ],
            },
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['candidates'] != null &&
            data['candidates'].isNotEmpty &&
            data['candidates'][0]['content'] != null &&
            data['candidates'][0]['content']['parts'] != null &&
            data['candidates'][0]['content']['parts'].isNotEmpty) {
          final String text =
              data['candidates'][0]['content']['parts'][0]['text'];
          return text;
        } else {
          return 'Error: Received empty response from AI.';
        }
      } else {
        try {
          final errorData = jsonDecode(response.body);
          final String errorMessage =
              errorData['error']?['message'] ?? 'Unknown API error';
          return 'API Error (${response.statusCode}): $errorMessage';
        } catch (_) {
          return 'Error: ${response.statusCode} - ${response.reasonPhrase}';
        }
      }
    } catch (e) {
      return 'Connection Error: $e';
    }
  }
}
