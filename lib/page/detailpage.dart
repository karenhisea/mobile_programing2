import 'package:flutter/material.dart';
import 'package:flutter2/page/datacv.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail CV")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Summary", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(DataCV.summary.isEmpty ? "-" : DataCV.summary),

            const SizedBox(height: 20),

            const Text("Experience", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(DataCV.experience.isEmpty ? "-" : DataCV.experience),
          ],
        ),
      ),
    );
  }
}