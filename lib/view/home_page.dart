import 'package:flutter/material.dart';
import 'text_page.dart';
import 'center_page.dart';
import 'container_page.dart';
import 'row_page.dart';
import 'expanded_page.dart';
import 'sizedbox_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  Widget buildModernMenu(String title, IconData icon, Widget page) {
    return Expanded(
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => page)),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: const Color(0xFF004A98)),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 60, bottom: 40, left: 24, right: 24),
              decoration: const BoxDecoration(
                color: Color(0xFF004A98),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Universitas Teknologi Yogyakarta', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  SizedBox(height: 8),
                  Text('UTY HEBAT!\nKampus Tercinta', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, height: 1.2)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      buildModernMenu('Visi & Misi\n(Text)', Icons.text_snippet_rounded, const TextPage()),
                      const SizedBox(width: 16),
                      buildModernMenu('Slogan\n(Center)', Icons.filter_center_focus, const CenterPage()),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      buildModernMenu('Fasilitas\n(Container)', Icons.business_rounded, const ContainerPage()),
                      const SizedBox(width: 16),
                      buildModernMenu('Layout Gedung\n(SizedBox)', Icons.space_dashboard_rounded, const SizedBoxPage()),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      buildModernMenu('Tim Proyek\n(Row)', Icons.group_rounded, const RowPage()),
                      const SizedBox(width: 16),
                      buildModernMenu('KTM Digital\n(Expanded)', Icons.badge_rounded, const ExpandedPage()),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}