import 'package:flutter/material.dart';
import 'package:gig_api_testing/login_api.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      showSemanticsDebugger: false,
      home:LoginApi(),
    );
  }
}