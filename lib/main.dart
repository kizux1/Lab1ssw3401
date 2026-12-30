import 'package:flutter/material.dart';

import 'custom_button.dart';
import 'custom_text.dart';

// Entry point of the Flutter application.
void main() {
  runApp(const MyApp());
}

/// Root widget that sets up the app theme and home layout.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Callback invoked when the custom button is tapped.
  void _handleButtonPressed() {
    debugPrint('Hello Flutter!');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(splashFactory: InkRipple.splashFactory),
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.purple],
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
                  onPressed: _handleButtonPressed,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
