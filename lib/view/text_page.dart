import 'package:flutter/material.dart';

class TextPage extends StatelessWidget {
  const TextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Visi & Misi (Text)')),
      body: const Padding(
        padding: EdgeInsets.all(30.0),
        child: Text(
          '“Menjadi Universitas yang unggul dalam bidang teknologi dan bisnis yang berwawasan global serta menghasilkan lulusan yang berkarakter.”',
          textAlign: TextAlign.justify,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, height: 1.6, color: Color(0xFF004A98), fontStyle: FontStyle.italic),
        ),
      ),
    );
  }
}