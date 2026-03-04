import 'package:flutter/material.dart';

class RowPage extends StatelessWidget {
  const RowPage({super.key});

  Widget _buildAvatar(String name, String role, Color bgColor) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(radius: 30, backgroundColor: bgColor, child: Text(name[0], style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold))),
        const SizedBox(height: 8),
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        Text(role, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tim Proyek Aplikasi (Row)')),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.symmetric(vertical: 30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('PIC Project Pengembangan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildAvatar('Afrizal', 'Frontend', Colors.blue.shade600),
                  _buildAvatar('Ibnu', 'Backend', const Color(0xFF121B33)),
                  _buildAvatar('Aziz', 'Database', Colors.teal.shade600),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}