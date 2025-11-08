import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:text_share_provider/controller/text_controller.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    final updatedText =context.watch<TextController>().text;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 187, 150, 137),
      ),
      body: Center(
        child: Text(updatedText,style: TextStyle(fontSize: 15),),
      ),
    );
  }
}