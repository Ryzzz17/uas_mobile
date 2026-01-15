import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/food_model.dart';
import '../models/order_model.dart';
import '../database/db_helper.dart';

class DetailFoodScreen extends StatelessWidget {
  final Food food;
  // Controller untuk menangkap input catatan
  final TextEditingController _noteCtrl = TextEditingController();

  DetailFoodScreen({super.key, required this.food});

  // Fungsi Tambah ke Database (Create)
  void _addToCart(BuildContext context) async {
    if (_noteCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Isi catatan terlebih dahulu!")),
      );
      return;
    }

    await DbHelper().insertOrder(OrderModel(
      foodName: food.name,
      quantity: 1,
      note: _noteCtrl.text,
    ));

    if (context.mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Sukses"),
          content: Text("${food.name} berhasil ditambah ke pesanan."),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Tutup Dialog
                Navigator.pop(context); // Kembali ke Home
              },
              child: const Text("OK"),
            )
          ],
        ),
      );
    }
  }

  // Fitur Tambahan: WhatsApp
  void _contactWhatsApp() async {
    final String url = "https://wa.me/628123456789?text=Saya mau pesan ${food.name}";
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Tidak dapat membuka $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Makanan")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Text(food.image, style: const TextStyle(fontSize: 120))),
            const SizedBox(height: 20),
            Text(food.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            Text("Rp ${food.price}", style: const TextStyle(fontSize: 22, color: Colors.orange, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Text(food.description, style: const TextStyle(fontSize: 16)),
            const Divider(height: 40),
            TextField(
              controller: _noteCtrl,
              decoration: const InputDecoration(
                labelText: "Catatan Pesanan",
                hintText: "Contoh: Pedas sekali / Tanpa seledri",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _contactWhatsApp,
                    icon: const Icon(Icons.chat),
                    label: const Text("WhatsApp"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _addToCart(context),
                    child: const Text("Pesan Sekarang"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}