import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'task_model.dart';

class GetTask extends StatefulWidget {
  const GetTask({super.key});

  @override
  State<GetTask> createState() => _GetTaskState();
}

class _GetTaskState extends State<GetTask> {
  bool isLoading = true;
  String errorMessage = "";
  List<TaskModel> tasks = [];

  Future<void> fetchTask() async {
    final url = Uri.parse(
      "https://lavender-buffalo-882516.hostingersite.com/gig_app/api/tasks",
    );
    try {
      final response = await http.get(
        url,
        headers: {
          "Accept": "application/json",
          "Authorization":
              "Bearer 161|cg44LKTFNDqNT83NvF9jphWnmJsn2eCf8ZQp9hpL5d43c720",
        },
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        setState(() {
          isLoading = false;
          tasks = (decoded["tasks"] as List)
              .map((e) => TaskModel.fromJson(e))
              .toList();
        });
      } else {
        setState(() {
          isLoading = false;
          errorMessage = "Failed to load tasks ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = "An error occurred: $e";
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchTask();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tasks")),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : errorMessage.isNotEmpty
            ? Text(errorMessage)
            : tasks.isEmpty
            ? const Text("No Tasks Listed")
            : ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      title: Text(task.jobTitle),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Employer: ${task.employer}"),
                          Text("Location: ${task.location ?? "N/A"}"),
                          Text("Pay: ${task.pay ?? "N/A"}"),
                          Text("Status: ${task.status ?? "N/A"}"),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
