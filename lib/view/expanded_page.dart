import 'package:flutter/material.dart';

class ExpandedPage extends StatelessWidget {
  const ExpandedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KTM Digital (Expanded)')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Kartu Mahasiswa', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),

              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 15, offset: Offset(0, 8))],
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Container(
                        color: const Color(0xFF004A98),
                        padding: const EdgeInsets.all(20),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('NAMA', style: TextStyle(color: Colors.white54, fontSize: 10, letterSpacing: 1.5)),
                            Text('Afrizal Ibnu Aziz', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                            SizedBox(height: 16),
                            Text('NPM', style: TextStyle(color: Colors.white54, fontSize: 10, letterSpacing: 1.5)),
                            Text('5230311114', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Container(
                        color: const Color(0xFFFFC107),
                        padding: const EdgeInsets.all(20),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('PRODI', style: TextStyle(color: Colors.black54, fontSize: 10, letterSpacing: 1.5)),
                            Text('Sistem\nInformasi', style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold)),
                            SizedBox(height: 16),
                            Text('SEMESTER', style: TextStyle(color: Colors.black54, fontSize: 10, letterSpacing: 1.5)),
                            Text('6', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w900)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}