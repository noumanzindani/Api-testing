import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginProvider with ChangeNotifier {
  bool _loading = false;
  String _errorMessage = "";
  String _responseMessage = "";

  bool get loading => _loading;
  String get errorMessage => _errorMessage;
  String get responseMessage => _responseMessage;

  Future<void> loginApi({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse(
      "https://lavender-buffalo-882516.hostingersite.com/gig_app/api/auth/login",
    );
    if (email.isEmpty || password.isEmpty) {
      _errorMessage = "All fields must be filled";
      notifyListeners();
      return;
    }

    _loading = true;
    _errorMessage = "";
    _responseMessage = "";
    notifyListeners();

    try {
      final request = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization":
              "Bearer 161|cg44LKTFNDqNT83NvF9jphWnmJsn2eCf8ZQp9hpL5d43c720",
        },
        body: jsonEncode({"email": email, "password": password}),
      );
      if (request.statusCode == 200 || request.statusCode == 201) {
        final response = jsonDecode(request.body);
        _responseMessage = response["message"] ?? "Task created successfully";
      } else {
        _responseMessage =
            "Failed to create task. Status: ${request.statusCode}";
      }
    } catch (e) {
      _errorMessage = "Something went wrong: $e";
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
