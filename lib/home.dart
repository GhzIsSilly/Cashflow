import 'package:cashflow/add_activity.dart';
import 'package:flutter/material.dart';
import 'profil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
Widget build(BuildContext context) {
  final List<String> daftarKegiatan = [
    "Membayar tagihan listrik",
    "Membeli bahan makanan",
    "Menabung untuk liburan",
    "Investasi saham",
    "Membayar cicilan motor",
    "beli es krim",
    "beli Kuota Internet",
    "Bayar Utang Kantin",
    "Top Up Game Online",
    "Bayar Uang Kas",
  ];
  return Scaffold(
    appBar: AppBar(
      title: const Text("Dashboard Keuangan"),
      backgroundColor: Colors.indigo,
      actions: [
        IconButton(
          icon: const Icon(Icons.account_circle),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfilScreen()),
            );
          },
        ),
      ],
    ),
    body: ListView.builder(
      itemCount: daftarKegiatan.length, // Jumlah item yang muncul
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 5,
          ),
          child: ListTile(
            leading:  CircleAvatar(
              backgroundColor: index % 2 == 0 ? Colors.blue : Colors.green, // Warna berbeda untuk pemasukan dan pengeluaran
              child: Icon(
                Icons.monetization_on,
                color: Colors.white,
              ),
            ),
            title: Text(daftarKegiatan[index]), // Ambil data sesuai urutan (index)
            subtitle: const Text("Hari ini"),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
            ),
            onTap: () {
              print("Anda mengklik ${daftarKegiatan[index]}");
            },
          ),
        );
      },
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddActivity()),
        );
      },
      child: const Icon(Icons.add),
      ),
    );
  }
}