import 'package:flutter/material.dart';
import '../../database/db_helper.dart';
import '../dashboard/dashboard_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  String gender = "Perempuan";

  Future<void> saveData() async {
    // 🔥 VALIDASI INPUT
    if (nameController.text.isEmpty || ageController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Semua data harus diisi")));
      return;
    }

    // 🔥 PARSE AGE (BIAR GA ERROR)
    int age = int.tryParse(ageController.text) ?? 0;

    // 🔥 SIMPAN KE DATABASE
    await DBHelper.instance.insertUser({
      'name': nameController.text,
      'age': age,
      'gender': gender,
      'start_date': DateTime.now().toString(),
    });

    // 🔥 NOTIFIKASI
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Data berhasil disimpan")));

    // 🔥 PINDAH KE DASHBOARD
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Onboarding")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: ageController,
              decoration: const InputDecoration(labelText: "Umur"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: saveData, child: const Text("Simpan")),
          ],
        ),
      ),
    );
  }
}
