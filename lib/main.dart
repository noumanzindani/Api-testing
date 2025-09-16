import 'package:flutter/cupertino.dart';
import 'package:gig_api_testing/myapp.dart';
import 'package:gig_api_testing/provider/login_provider.dart';
import 'package:gig_api_testing/provider/task_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
      ],
      child: const MyApp(),
    ),
  );
}
