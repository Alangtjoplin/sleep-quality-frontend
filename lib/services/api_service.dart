import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

static const String baseUrl = "https://web-production-74b14.up.railway.app/predict";

  static Future<Map<String, dynamic>> sendSleepData(Map<String, dynamic> data) async {
    try {

      final apiData = {
        "age": data["age"] ?? 25,
        "sleep_duration": data["sleep_duration"] ?? 8.0,
        "awakenings": data["wake_ups"] ?? 0,
        "caffeine_consumption": data["caffeine_mg"] ?? 0.0,
        "alcohol_consumption": data["alcohol_units"] ?? 0.0,
        "exercise_frequency": data["exercise_frequency"] ?? 3,
        "gender": data["gender_male"] == true ? "Male" : "Female",
        "smoking_status": data["smoker"] == true ? "Yes" : "No",
      };

      print("Sending to backend (8 features): $apiData");

      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(apiData),
      );

      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          return decoded;
        }
        return {"result": decoded};
      } else {
        return {
          "error": "Server error",
          "status": response.statusCode,
          "message": response.body
        };
      }
    } catch (e) {
      print("Error: $e");
      return {"error": "Failed to connect: $e"};
    }
  }
}