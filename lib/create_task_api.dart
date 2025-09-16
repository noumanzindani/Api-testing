// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class CreateTaskApi extends StatefulWidget {
//   const CreateTaskApi({super.key});

//   @override
//   State<CreateTaskApi> createState() => _CreateTaskApiState();
// }

// class _CreateTaskApiState extends State<CreateTaskApi> {
//   final TextEditingController _jobtitle = TextEditingController();
//   final TextEditingController _employer = TextEditingController();
//   final TextEditingController _location = TextEditingController();
//   final TextEditingController _supervisorcontactnumber = TextEditingController();
//   final TextEditingController _workinghours = TextEditingController();
//   final TextEditingController _pay = TextEditingController();
//   final TextEditingController _taskdatetime = TextEditingController();
//   final TextEditingController _notes = TextEditingController();

//   bool loading = false;
//   String errorMessage = "";
//   String responseMessage = "";

//   Future<void> createTask() async {
//     final url = Uri.parse(
//       "https://lavender-buffalo-882516.hostingersite.com/gig_app/api/tasks",
//     );

//     if (_jobtitle.text.isEmpty ||
//         _employer.text.isEmpty ||
//         _location.text.isEmpty ||
//         _supervisorcontactnumber.text.isEmpty ||
//         _workinghours.text.isEmpty ||
//         _pay.text.isEmpty ||
//         _taskdatetime.text.isEmpty ||
//         _notes.text.isEmpty) {
//       setState(() {
//         errorMessage = "All fields must be filled";
//       });
//       return;
//     }

//     setState(() {
//       loading = true;
//       errorMessage = "";
//       responseMessage = "";
//     });

//     try {
//       final request = await http.post(
//         url,
//         headers: {
//           "Content-Type": "application/json",
//           "Accept": "application/json",
//           "Authorization":
//               "Bearer 161|cg44LKTFNDqNT83NvF9jphWnmJsn2eCf8ZQp9hpL5d43c720",
//         },
//         body: jsonEncode({
//           "job_title": _jobtitle.text,
//           "employer": _employer.text,
//           "location": _location.text,
//           "supervisor_contact_number": _supervisorcontactnumber.text,
//           "working_hours": _workinghours.text,
//           "pay": _pay.text,
//           "task_date_time": _taskdatetime.text,
//           "notes": _notes.text,
//         }),
//       );

//       if (request.statusCode == 200 || request.statusCode == 201) {
//         final response = jsonDecode(request.body);
//         setState(() {
//           responseMessage = response["message"] ?? "Task created successfully";
//         });
//       } else {
//         setState(() {
//           responseMessage =
//               "Failed to create task. Status: ${request.statusCode}";
//         });
//       }
//     } catch (e) {
//       setState(() {
//         errorMessage = "Something went wrong: $e";
//       });
//     } finally {
//       setState(() {
//         loading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Create Task")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               TextField(controller: _jobtitle, decoration: const InputDecoration(labelText: "Job Title")),
//               TextField(controller: _employer, decoration: const InputDecoration(labelText: "Employer")),
//               TextField(controller: _location, decoration: const InputDecoration(labelText: "Location")),
//               TextField(controller: _supervisorcontactnumber, decoration: const InputDecoration(labelText: "Supervisor Contact")),
//               TextField(controller: _workinghours, decoration: const InputDecoration(labelText: "Working Hours")),
//               TextField(controller: _pay, decoration: const InputDecoration(labelText: "Pay")),
//               TextField(controller: _taskdatetime, decoration: const InputDecoration(labelText: "Task Date Time")),
//               TextField(controller: _notes, decoration: const InputDecoration(labelText: "Notes")),
//               const SizedBox(height: 20),
//               loading
//                   ? const CircularProgressIndicator()
//                   : ElevatedButton(
//                       onPressed: createTask,
//                       child: const Text("Create Task"),
//                     ),
//               const SizedBox(height: 20),
//               if (errorMessage.isNotEmpty)
//                 Text(errorMessage, style: const TextStyle(color: Colors.red)),
//               if (responseMessage.isNotEmpty)
//                 Text(responseMessage, style: const TextStyle(color: Colors.green)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:gig_api_testing/provider/task_provider.dart';
import 'package:provider/provider.dart';

class CreateTaskApi extends StatefulWidget {
  const CreateTaskApi({super.key});

  @override
  State<CreateTaskApi> createState() => _CreateTaskApiState();
}

class _CreateTaskApiState extends State<CreateTaskApi> {
  final TextEditingController _jobtitle = TextEditingController();
  final TextEditingController _employer = TextEditingController();
  final TextEditingController _location = TextEditingController();
  final TextEditingController _supervisorcontactnumber =
      TextEditingController();
  final TextEditingController _workinghours = TextEditingController();
  final TextEditingController _pay = TextEditingController();
  final TextEditingController _taskdatetime = TextEditingController();
  final TextEditingController _notes = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Create Task")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _jobtitle,
                decoration: const InputDecoration(labelText: "Job Title"),
              ),
              TextField(
                controller: _employer,
                decoration: const InputDecoration(labelText: "Employer"),
              ),
              TextField(
                controller: _location,
                decoration: const InputDecoration(labelText: "Location"),
              ),
              TextField(
                controller: _supervisorcontactnumber,
                decoration: const InputDecoration(
                  labelText: "Supervisor Contact",
                ),
              ),
              TextField(
                controller: _workinghours,
                decoration: const InputDecoration(labelText: "Working Hours"),
              ),
              TextField(
                controller: _pay,
                decoration: const InputDecoration(labelText: "Pay"),
              ),
              TextField(
                controller: _taskdatetime,
                decoration: const InputDecoration(labelText: "Task Date Time"),
              ),
              TextField(
                controller: _notes,
                decoration: const InputDecoration(labelText: "Notes"),
              ),
              const SizedBox(height: 20),
              taskProvider.loading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () {
                        taskProvider.createTask(
                          jobTitle: _jobtitle.text,
                          employer: _employer.text,
                          location: _location.text,
                          supervisorContact: _supervisorcontactnumber.text,
                          workingHours: _workinghours.text,
                          pay: _pay.text,
                          taskDateTime: _taskdatetime.text,
                          notes: _notes.text,
                        );
                      },
                      child: const Text("Create Task"),
                    ),
              const SizedBox(height: 20),
              if (taskProvider.errorMessage.isNotEmpty)
                Text(
                  taskProvider.errorMessage,
                  style: const TextStyle(color: Colors.red),
                ),
              if (taskProvider.responseMessage.isNotEmpty)
                Text(
                  taskProvider.responseMessage,
                  style: const TextStyle(color: Colors.green),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
