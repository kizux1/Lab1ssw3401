import 'package:flutter/material.dart';
import 'custom_button.dart';
import 'custom_text.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.blue,
                Colors.purple,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CustomText(
                  'My First Flutter App',
                  fontSize: 32,
                  color: Colors.white,
                ),
                const SizedBox(height: 20),
                CustomButton(
                  label: 'Click Me!',
                  onPressed: () {
                    debugPrint('Hello Flutter!');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
