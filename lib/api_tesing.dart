import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiTesing extends StatefulWidget {
  const ApiTesing({super.key});

  @override
  State<ApiTesing> createState() => _ApiTesingState();
}

class _ApiTesingState extends State<ApiTesing> {
  bool loading = true;
  String result = "";

  Future<void> getData() async {
    final url = Uri.parse("https://lavender-buffalo-882516.hostingersite.com/gig_app/api/get-list");
    try {
      final response = await http.get(
        url,
        headers: {
          "content-type": "application/json",
          "Authorization": "Bearer 129|pLAPa7YoxHddUXTue1Ovk2WqHm1jOKVNRcHmqxOddfc65394",
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          loading = false;
          result = response.body; // ✅ use body instead of toString
        });
      } else {
        setState(() {
          loading = false;
          result = "Error: ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        loading = false;
        result = "Exception: $e";
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("API Testing")),
      body: Center(
        child: loading
            ? const CircularProgressIndicator() 
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Text(result),
              ),
      ),
    );
  }
}
