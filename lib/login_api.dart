import 'package:flutter/material.dart';
import 'package:gig_api_testing/provider/login_provider.dart';
import 'package:provider/provider.dart';

class LoginApi extends StatefulWidget {
  const LoginApi({super.key});

  @override
  State<LoginApi> createState() => _LoginApiState();
}

class _LoginApiState extends State<LoginApi> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  // bool loading = false;
  // String errorMessage = "";
  // Map<String, dynamic>? responseData;

  // Future<void> loginApi() async {
  //   final url = Uri.parse(
  //     "https://lavender-buffalo-882516.hostingersite.com/gig_app/api/auth/login",
  //   );

  //   if (_email.text.isEmpty && _password.text.isEmpty) {
  //     setState(() {
  //       errorMessage = "Email and password cannot be empty";
  //     });
  //     return;
  //   }

  //   setState(() {
  //     loading = true;
  //     errorMessage = "";
  //   });

  //   try {
  //     final response = await http.post(
  //       url,
  //       headers: {
  //         "Accept": "application/json",
  //         "Authorization":
  //             "Bearer 161|cg44LKTFNDqNT83NvF9jphWnmJsn2eCf8ZQp9hpL5d43c720",
  //       },
  //       body: {
  //         "email": _email.text,
  //         "password": _password.text,
  //       },
  //     );

  //     if (response.statusCode == 200) {
  //       final data = json.decode(response.body);
  //       setState(() {
  //         responseData = data;
  //       });
  //     } else {
  //       setState(() {
  //         errorMessage = "Login failed: ${response.reasonPhrase}";
  //       });
  //     }
  //   } catch (e) {
  //     setState(() {
  //       errorMessage = "Something went wrong: $e";
  //     });
  //   } finally {
  //     setState(() {
  //       loading = false;
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<LoginProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _email,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: _password,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password"),
            ),
            const SizedBox(height: 20),
            taskProvider.loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () => taskProvider.loginApi(
                      email: _email.text,
                      password: _password.text,
                    ),
                    child: const Text("Login"),
                  ),
            const SizedBox(height: 20),
            if (taskProvider.errorMessage.isNotEmpty)
              Text(
                taskProvider.errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
            if (taskProvider.responseMessage != null)
              Text(taskProvider.responseMessage.toString()),
          ],
        ),
      ),
    );
  }
}
