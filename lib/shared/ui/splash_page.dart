import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF00020A),
              Color(0xFF01051B),
              Color(0xFF05062C),
              Color(0xFF0D053D),
              Color(0xFF1A0746),
              Color(0xFF26074F),
              Color(0xFF320757),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // LOGO
                Container(
                  height: 110,
                  width: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color.fromARGB(255, 255, 145, 15),
                        Color.fromARGB(255, 254, 161, 0),
                        Color.fromARGB(255, 252, 178, 0),
                        Color.fromARGB(255, 249, 193, 0),
                        Color.fromARGB(255, 244, 209, 0),
                        Color.fromARGB(255, 238, 225, 0),
                        Color.fromARGB(255, 231, 240, 29),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromARGB(255, 239, 192, 4),
                        blurRadius: 18,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.vpn_key_rounded,
                    size: 56,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 32),

                const Text(
                  "AuthySim",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "Securing your session…",
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF94A3B8),
                  ),
                ),

                const SizedBox(height: 40),

                const SizedBox(
                  width: 36,
                  height: 36,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: Color.fromARGB(255, 252, 178, 0),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
