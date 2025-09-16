import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TaskProvider with ChangeNotifier {
  bool _loading = false;
  String _errorMessage = "";
  String _responseMessage = "";

  bool get loading => _loading;
  String get errorMessage => _errorMessage;
  String get responseMessage => _responseMessage;

  Future<void> createTask({
    required String jobTitle,
    required String employer,
    required String location,
    required String supervisorContact,
    required String workingHours,
    required String pay,
    required String taskDateTime,
    required String notes,
  }) async {
    final url = Uri.parse(
      "https://lavender-buffalo-882516.hostingersite.com/gig_app/api/tasks",
    );

    if (jobTitle.isEmpty ||
        employer.isEmpty ||
        location.isEmpty ||
        supervisorContact.isEmpty ||
        workingHours.isEmpty ||
        pay.isEmpty ||
        taskDateTime.isEmpty ||
        notes.isEmpty) {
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
        body: jsonEncode({
          "job_title": jobTitle,
          "employer": employer,
          "location": location,
          "supervisor_contact_number": supervisorContact,
          "working_hours": workingHours,
          "pay": pay,
          "task_date_time": taskDateTime,
          "notes": notes,
        }),
      );

      if (request.statusCode == 200 || request.statusCode == 201) {
        final response = jsonDecode(request.body);
        _responseMessage =
            response["message"] ?? "Task created successfully";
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
