import 'dart:convert';
import 'package:http/http.dart' as http;


class ApiProvider {
  final String baseUrl = "https://jsonplaceholder.typicode.com";

  Future<List<dynamic>> fetchTasks() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/todos"),
        headers: {
          "Accept": "application/json",
          "User-Agent":
              "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
              "(KHTML, like Gecko) Chrome/113.0.0.0 Safari/537.36",
        },
      );

      if (response.statusCode == 200) {
       print("Response: ${response.body}");
        return json.decode(response.body);
      } else {
        print("Error! Status code: ${response.statusCode}");
        print("Body: ${response.body}");
        throw Exception("Failed to load tasks");
      }
    } catch (e) {
      print("Exception caught: $e");
      throw e;
    }
  }
}