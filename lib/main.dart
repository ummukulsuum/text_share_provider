import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:text_share_provider/controller/text_controller.dart';
import 'package:text_share_provider/views/home.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => TextController(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FirstPage());
  }
}

// Create a text field on one page and display
// the typed text on another page using Provider.
