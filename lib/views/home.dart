import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:text_share_provider/controller/text_controller.dart';
import 'package:text_share_provider/views/second_page.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    final indicator = context.watch<TextController>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 187, 150, 137),
        centerTitle: true,
        title: Text('Share Text'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                onChanged: (output) {
                  context.read<TextController>().sharedText(output);
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'type something..',
                ),
              ),
            ),
            SizedBox(height: 15),

            indicator.isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      await context.read<TextController>().startLoading();
                      Navigator.push(
                        // ignore: use_build_context_synchronously
                        context,
                        MaterialPageRoute(builder: (context) => SecondPage()),
                      );
                    },
                    child: Text('click'),
                  ),
          ],
        ),
      ),
    );
  }
}
