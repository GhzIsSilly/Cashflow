import 'package:flutter/material.dart';

void main() {
  runApp(const ProfilScreen());
}

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Profil Pertamaku"),
          backgroundColor: Colors.blueAccent,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Widget Ikon (Bisa dianggap sebagai foto profil)
              const Icon(
                Icons.account_circle,
                size: 100, 
                color: Colors.blue,
              ),

              // Widget Teks Nama
              const Text(
                "Ghazi Al-Ghifari",
                style: TextStyle(
                  fontSize: 24,     
                  fontWeight: FontWeight.bold,
                ),
              ),

              // Widget Teks Deskripsi
              const Text("Siswa SMKN 1 SAMPIT - Belajar Flutter"),

              const SizedBox(height: 20), // Memberi jarak kosong

              // Widget Row untuk info tambahan
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.location_on, color: Colors.red),
                  Text("Sampit, Indonesia"),
                ],
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: () {
                  Navigator.pop(context); // Kembali ke halaman sebelumnya
                },
                child: const Text('Keluar / Kembali', style: TextStyle(color: Colors.white)),
              )
            ],
          ),
        ),
      ),
    );
  }
}