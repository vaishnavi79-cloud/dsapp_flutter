import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

class ApiService {
  // <-- << SET YOUR BACKEND URL HERE >> -->
  // For Render:
  static const String baseUrl = 'https://dsappbackend1.onrender.com';
  // For local emulator (if using emulator + local docker): 'http://10.0.2.2:8000'

  static Future<FoodEntryOut> addEntry(FoodEntryCreate entry) async {
    final url = Uri.parse('$baseUrl/add-entry');
    final res = await http.post(url, headers: {'Content-Type': 'application/json'}, body: jsonEncode(entry.toJson()));
    if (res.statusCode == 200) return FoodEntryOut.fromJson(jsonDecode(res.body));
    throw Exception('Add entry failed: ${res.statusCode} ${res.body}');
  }

  static Future<List<FoodEntryOut>> history({String? itemName}) async {
    final q = itemName != null && itemName.isNotEmpty ? '?item_name=${Uri.encodeComponent(itemName)}' : '';
    final url = Uri.parse('$baseUrl/history$q');
    final res = await http.get(url, headers: {'Accept': 'application/json'});
    if (res.statusCode == 200) {
      final list = jsonDecode(res.body) as List;
      return list.map((e) => FoodEntryOut.fromJson(e)).toList();
    }
    throw Exception('History failed: ${res.statusCode}');
  }

  static Future<Map<String, dynamic>> wastageSummary() async {
    final url = Uri.parse('$baseUrl/wastage-summary');
    final res = await http.get(url);
    if (res.statusCode == 200) return jsonDecode(res.body) as Map<String, dynamic>;
    throw Exception('Wastage summary failed: ${res.statusCode}');
  }

  static Future<Map<String, dynamic>> predict(String itemName, int days) async {
    final url = Uri.parse('$baseUrl/predict?item_name=${Uri.encodeComponent(itemName)}&days=$days');
    final res = await http.get(url);
    if (res.statusCode == 200) return jsonDecode(res.body) as Map<String, dynamic>;
    // handle common status codes
    if (res.statusCode == 404) throw Exception('No data found for item');
    if (res.statusCode == 204) return {'prediction': [], 'note': 'No content'};
    if (res.statusCode == 400) {
      // backend returns details string like "Need at least 10 data points"
      final body = jsonDecode(res.body);
      throw Exception(body is Map && body['detail'] != null ? body['detail'] : 'Bad request');
    }
    throw Exception('Predict failed: ${res.statusCode} ${res.body}');
  }
}
