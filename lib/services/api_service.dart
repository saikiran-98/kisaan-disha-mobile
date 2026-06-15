import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      "https://kisaan-disha-backend-production.up.railway.app";

  static Future<Map<String, dynamic>?> login(
      String mobileNumber, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "mobileNumber": mobileNumber,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return null;
  }

  // static Future<Map<String, dynamic>?> submitQuery(
  //     String cropName, String question) async {
  //   final response = await http.post(
  //     Uri.parse("$baseUrl/queries"),
  //     headers: {
  //       "Content-Type": "application/json",
  //     },
  //     body: jsonEncode({
  //       "userId": 1,
  //       "cropName": cropName,
  //       "question": question,
  //       "imageUrl": "sample.jpg"
  //     }),
  //   );
  //   print("STATUS: ${response.statusCode}");

  //   if (response.statusCode == 200) {
  //     print("BODY: ${response.body}");
  //     return jsonDecode(response.body);
  //   }

  //   return null;
  // }

  static Future<Map<String, dynamic>?> submitQuery(
      int userId, String cropName, String question) async {
    final response = await http.post(
      Uri.parse("$baseUrl/queries"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "userId": userId,
        "cropName": cropName,
        "question": question,
        "imageUrl": "sample.jpg"
      }),
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return null;
  }

  static Future<List<dynamic>> getHistory(int userId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/queries/$userId"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return [];
  }

  static Future<bool> register(String fullName, String mobileNumber,
      String password, String village, String district, String state) async {
    final response = await http.post(
      Uri.parse("$baseUrl/auth/register"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "fullName": fullName,
        "mobileNumber": mobileNumber,
        "password": password,
        "village": village,
        "district": district,
        "state": state,
        "preferredLanguage": "Telugu"
      }),
    );

    return response.statusCode == 200 &&
        response.body.contains("User registered successfully");
  }
}
