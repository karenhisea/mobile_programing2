import 'package:flutter/material.dart';
import 'package:flutter2/page/beranda.dart';
import 'package:flutter2/page/profile.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentPage = 0;

  // 1. Simpan data di sini agar bisa diakses kedua halaman
  String userSummary = "";
  String userExperience = "";

  @override
  Widget build(BuildContext context) {
    // 2. Kita buat list pages di dalam build agar datanya terupdate saat setstate
    final List<Widget> pages = [
      BerandaPage(), 
      ProfilePage(
        summary: userSummary,
        experience: userExperience,
      ),

    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: pages[currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Beranda"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}