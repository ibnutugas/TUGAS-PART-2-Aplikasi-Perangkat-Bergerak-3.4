import 'package:flutter/material.dart';

class SizedBoxPage extends StatelessWidget {
  const SizedBoxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layout (SizedBox)')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 250,
                height: 60,
                decoration: BoxDecoration(color: const Color(0xFF121B33),
                    borderRadius: BorderRadius.circular(12)),
                child: const Center(child: Text('Gedung Pusat',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)))),

            const SizedBox(height: 50),


            const SizedBox(height: 50),

            Container(width: 250,
                height: 60,
                decoration: BoxDecoration(color: const Color(0xFFFFC107),
                    borderRadius: BorderRadius.circular(12)),
                child: const Center(child: Text('Laboratorium',
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.bold)))),
          ],
        ),
      ),
    );
  }
  }