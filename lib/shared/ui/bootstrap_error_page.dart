import 'package:flutter/material.dart';

class BootstrapErrorPage extends StatelessWidget {
  const BootstrapErrorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Failed to initialize app.\nPlease restart.",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
