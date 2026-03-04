import 'package:flutter/material.dart';

class CenterPage extends StatelessWidget {
  const CenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Slogan (Center)')),
      body: const Center(
        child: Text(
          'UTY\nHEBAT!',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 60, fontWeight: FontWeight.w900, color: Color(0xFF004A98), letterSpacing: 4),
        ),
      ),
    );
  }
}