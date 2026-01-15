import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../database/db_helper.dart';

class EditOrderScreen extends StatefulWidget {
  final OrderModel order;
  const EditOrderScreen({super.key, required this.order});

  @override
  State<EditOrderScreen> createState() => _EditOrderScreenState();
}

class _EditOrderScreenState extends State<EditOrderScreen> {
  late TextEditingController _noteCtrl;

  @override
  void initState() {
    super.initState();
    // Isi controller dengan data lama
    _noteCtrl = TextEditingController(text: widget.order.note);
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  // Fungsi Update
  void _update() async {
    widget.order.note = _noteCtrl.text;
    await DbHelper().updateOrder(widget.order);
    if (mounted) {
      Navigator.pop(context); // Kembali ke list
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Catatan")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Mengedit pesanan: ${widget.order.foodName}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            TextField(
              controller: _noteCtrl,
              decoration: const InputDecoration(
                labelText: "Catatan Baru",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _update,
                child: const Text("Simpan Perubahan"),
              ),
            )
          ],
        ),
      ),
    );
  }
}