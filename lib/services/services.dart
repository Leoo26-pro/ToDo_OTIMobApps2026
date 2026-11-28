import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:oprec_mob/models/task_model.dart';

class ApiService {
  // Gunakan 10.0.2.2 untuk Android Emulator/LDPlayer, atau IP Wi-Fi laptop (mis. http://192.168.1.5:5000/api)
  static const String baseUrl = 'https://backend-mob-apps.vercel.app/api';

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Future<Map<String, String>> _authHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // --- AUTH ---
  static Future<Map<String, dynamic>> register(String username, String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'email': email, 'password': password}),
    );
    return {'statusCode': res.statusCode, 'data': jsonDecode(res.body)};
  }

  static Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    final data = jsonDecode(res.body);
    if (res.statusCode == 200 && data['token'] != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', data['token']);
    }
    return {'statusCode': res.statusCode, 'data': data};
  }

  static Future<String> getUsername() async {
    final res = await http.get(Uri.parse('$baseUrl/auth/me'), headers: await _authHeaders());
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data['user']?['username'] ?? 'User';
    }
    return 'User';
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  // --- TASKS ---
  static Future<List<TaskItem>> getTasks() async {
    final res = await http.get(Uri.parse('$baseUrl/tasks'), headers: await _authHeaders());
    if (res.statusCode == 200) {
      final List list = jsonDecode(res.body)['tasks'] ?? [];
      return list.map((e) => TaskItem.fromJson(e)).toList();
    }
    throw Exception('Gagal memuat tugas');
  }

  static Future<TaskItem> createTask({
    required String title,
    required String description,
    required String priority,
    DateTime? dueDate,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/tasks'),
      headers: await _authHeaders(),
      body: jsonEncode({
        'title': title,
        'description': description,
        'priority': priority,
        if (dueDate != null) 'dueDate': dueDate.toIso8601String(),
      }),
    );
    final data = jsonDecode(res.body);
    if (res.statusCode == 201) {
      return TaskItem.fromJson(data['task']);
    }
    throw Exception(data['message'] ?? 'Gagal menambah tugas');
  }

  static Future<void> toggleTaskStatus(String id, bool isCompleted) async {
    await http.put(
      Uri.parse('$baseUrl/tasks/$id'),
      headers: await _authHeaders(),
      body: jsonEncode({'isCompleted': isCompleted}),
    );
  }

  static Future<void> deleteTask(String id) async {
    await http.delete(
      Uri.parse('$baseUrl/tasks/$id'),
      headers: await _authHeaders(),
    );
  }
}
