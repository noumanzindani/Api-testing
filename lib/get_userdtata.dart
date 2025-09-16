import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GetUserdtata extends StatefulWidget {
  const GetUserdtata({super.key});

  @override
  State<GetUserdtata> createState() => _GetUserdtataState();
}

class _GetUserdtataState extends State<GetUserdtata> {
  bool loading = true;
  String error = "";
  Map<String, dynamic>? userData;

  Future<void> getUserData() async {
    final url = Uri.parse(
      "https://lavender-buffalo-882516.hostingersite.com/gig_app/api/get-user",
    );
    try {
      final response = await http.get(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization":
              " Bearer 161|cg44LKTFNDqNT83NvF9jphWnmJsn2eCf8ZQp9hpL5d43c720",
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          loading = false;
          userData = jsonDecode(response.body)["data"];
        });
      } else {
        setState(() {
          loading = false;
          error = "Failed to load user ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        loading = false;
        error = "An error occurred: $e";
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
      body: Column(
        children: [
          loading
              ? CircularProgressIndicator()
              : error.isNotEmpty
              ? Text(error)
              : userData == null
              ? Center(child: Text("No User data Found"))
              : Column(children: [
                Text("Name: ${userData!["name"]}"),
                Text("Email :${userData!["email"]}"),
                Text("data : ${userData!["role"]}"),
                Text("time :${userData!["email_verified_at"]}"),
                Text("otp status : ${userData!["otp_status"]}")

              ]),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class UserScreen extends StatelessWidget {
//   final ApiService apiService = ApiService();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("User Profile")),
//       body: FutureBuilder<UserResponse?>(
//         future: apiService.getUser(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           if (snapshot.hasError) {
//             return Center(child: Text("Error: ${snapshot.error}"));
//           }
//           if (!snapshot.hasData || snapshot.data?.data == null) {
//             return const Center(child: Text("No data available"));
//           }

//           final user = snapshot.data!.data!;

//           return Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CircleAvatar(
//                   radius: 40,
//                   backgroundImage: NetworkImage(
//                     "https://yourapi.com/images/${user.profileImage ?? "default.jpg"}",
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Text("Name: ${user.name}", style: TextStyle(fontSize: 18)),
//                 Text("Email: ${user.email}", style: TextStyle(fontSize: 16)),
//                 Text("Phone: ${user.phoneNumber ?? "N/A"}", style: TextStyle(fontSize: 16)),
//                 Text("Status: ${user.status}", style: TextStyle(fontSize: 16)),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
