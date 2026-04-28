import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter2/page/profile.dart'; // Pastikan path ini benar
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  // CONTROLLER UNTUK MENGAMBIL INPUT
  final TextEditingController _summaryController = TextEditingController();
  final TextEditingController _experienceController = TextEditingController();

  @override
  void dispose() {
    _summaryController.dispose();
    _experienceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form CV"),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ================= FORM SUMMARY =================
            TextField(
              controller: _summaryController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Summary",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            // ================= FORM EXPERIENCE =================
            TextField(
              controller: _experienceController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: "Experience",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // ================= BUTTON SUBMIT =================
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  assetImagepath: AnimatedImage.confirm,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText(
                    "Apakah kamu ingin menambahkan data ke Profile?",
                  ),
                  onConfirmButtonPressed: (ctx) {
                    // 1. Hilangkan Dialog
                    Navigator.pop(ctx);

                    // 2. Munculkan Toast
                    CherryToast.success(
                      title: const Text("Berhasil menambahkan data!"),
                    ).show(context);

                    // 3. PINDAH KE PROFILE PAGE DAN KIRIM DATA CONTROLLER
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfilePage(
                          summary: _summaryController.text,
                          experience: _experienceController.text,
                        ),
                      ),
                    );
                  },
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    "Submit",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ================= BUTTON DELETE (Reset Form) =================
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  assetImagepath: AnimatedImage.warning,
                  buttonsColor: Colors.red,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText(
                    "Apakah kamu ingin menghapus isi form?",
                  ),
                  onConfirmButtonPressed: (ctx) {
                    Navigator.pop(ctx);
                    // Membersihkan isi textfield
                    _summaryController.clear();
                    _experienceController.clear();
                    
                    CherryToast.success(
                      title: const Text("Berhasil menghapus data!"),
                    ).show(context);
                  },
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    "Delete",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 5),

            // ================= ALERT DIALOG BIASA =================
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Info"),
                    content: const Text("Silahkan isi Summary dan Experience sebelum Submit."),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Tutup"),
                      ),
                    ],
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Text(
                    "Show Dialog",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}