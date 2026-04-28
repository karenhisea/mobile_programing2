import 'package:flutter/material.dart';
import 'package:flutter2/page/beranda.dart';


class ProfilePage extends StatefulWidget {
  final String summary;
  final String experience;

  const ProfilePage({
    super.key,
    required this.summary,
    required this.experience,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              // Header Image & Avatar
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'image/foto2.jpg',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 200,
                  child: const Align(
                    alignment: Alignment(0.0, 2.5),
                    child: CircleAvatar(
                      backgroundImage: AssetImage(
                        'image/foto1.jpg',
                      ),
                      radius: 60.0,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 60),

              // Nama Statis
              const Text(
                "Karen Hisea",
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.blueGrey,
                  letterSpacing: 2.0,
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 20),

              // BAGIAN YANG BISA DIKLIK: LONDON, USA
              InkWell(
                onTap: () {
                  // Navigasi ke halaman detail baru
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailDataPage(
                        summary: widget.summary,
                        experience: widget.experience,
                      ),
                    ),
                  );
                },
                child: Text.rich(
    TextSpan(
      children: [
        // Bagian London, USA
        TextSpan(
          text: "Kuningan, Jakarta Selatan\n",
          style: TextStyle(
            color: Colors.blueGrey, // Warna abu-abu
            fontSize: 18,
            fontWeight: FontWeight.w300,
          ),
        ),
        TextSpan(
          text: "McLaren Software Engineer",
          style: TextStyle(
            color: Colors.black45,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
    textAlign: TextAlign.center,
    style: TextStyle(
      height: 2.5,
      letterSpacing: 2.0,
    ),
  ),
),
              

              const SizedBox(height: 20),


              // Stats Card (Tetap Ada)
              Card(
                color: Colors.white,
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatColumn("Project", "7"),
                      _buildStatColumn("Followers", "10k"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Helper untuk Kolom Statistik
  Widget _buildStatColumn(String title, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.blueAccent,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// HALAMAN BARU UNTUK MENAMPILKAN DETAIL
// ==========================================
class DetailDataPage extends StatelessWidget {
  final String summary;
  final String experience;

  const DetailDataPage({
    super.key,
    required this.summary,
    required this.experience,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Experience & Summary"),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "About Me / Summary",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 10),
            _buildBoxData(summary),
            
            const SizedBox(height: 30),
            
            const Text(
              "Work Experience",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 10),
            _buildBoxData(experience),
          ],
        ),
      ),
    );
  }

  Widget _buildBoxData(String data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        data.isEmpty ? "Data belum diisi" : data,
        style: const TextStyle(fontSize: 16, height: 1.5),
      ),
    );
  }
}