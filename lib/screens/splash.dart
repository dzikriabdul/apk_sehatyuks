import 'package:flutter/material.dart';

import '../theme.dart';
import 'home_shell.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: hijauTua,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo.png', width: 140),
            const SizedBox(height: 20),
            const Text(
              'Sehat Yuks',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Kenali, cegah, dan hidup sehat',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 32),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: hijauTua,
                minimumSize: const Size(160, 48),
              ),
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute<void>(builder: (_) => const HomeShell()),
              ),
              child: const Text('Mulai'),
            ),
          ],
        ),
      ),
    );
  }
}
