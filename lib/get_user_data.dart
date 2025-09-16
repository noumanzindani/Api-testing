import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gig_api_testing/user_model.dart';
import 'package:http/http.dart' as http;

class GetUserData extends StatefulWidget {
  const GetUserData({super.key});

  @override
  State<GetUserData> createState() => _GetUserDataState();
}

class _GetUserDataState extends State<GetUserData> {
  bool loading = true;
  String error = "";
  User? userData;

  Future<void> getUserData() async {
    final url = Uri.parse(
      "https://lavender-buffalo-882516.hostingersite.com/gig_app/api/get-user",
    );
    try {
      final response = await http.get(
        url,
        headers: {
          "Authorization":
              "Bearer 129|pLAPa7YoxHddUXTue1Ovk2WqHm1jOKVNRcHmqxOddfc65394",
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final userJson = responseData["data"]; // single user object
        setState(() {
          loading = false;
          userData = User.fromJson(userJson); // convert into User model
        });
      } else {
        setState(() {
          loading = false;
          error = "Error: ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        loading = false;
        error = e.toString();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Data")),
      body: Center(
        child: loading
            ? CircularProgressIndicator()
            : error.isNotEmpty
            ? Text(error)
            : userData == null
            ? Text("No data found")
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Name: ${userData!.name}"),
                  Text("Email: ${userData!.email}"),
                  Text("Phone: ${userData!.phoneNumber ?? "No phone"}"),
                  Text("Status: ${userData!.status}"),
                  SizedBox(height: 20),
                  Text("Skills:"),
                  ...userData!.skills.map((skill) => Text(skill)),
                ],
              ),
      ),
    );
  }
}
