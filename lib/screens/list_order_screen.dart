import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/order_model.dart';
import 'edit_order_screen.dart';

class ListOrderScreen extends StatefulWidget {
  const ListOrderScreen({super.key});

  @override
  State<ListOrderScreen> createState() => _ListOrderScreenState();
}

class _ListOrderScreenState extends State<ListOrderScreen> {
  List<OrderModel> _orders = [];

  @override
  void initState() {
    super.initState();
    _refreshOrders();
  }

  // Fungsi Read Data
  void _refreshOrders() async {
    final data = await DbHelper().getOrders();
    setState(() {
      _orders = data;
    });
  }

  // Fungsi Delete dengan Konfirmasi Dialog
  void _confirmDelete(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Pesanan?"),
        content: const Text("Data ini akan dihapus permanen dari keranjang."),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal")),
          ElevatedButton(
            onPressed: () async {
              await DbHelper().deleteOrder(id);
              Navigator.pop(context);
              _refreshOrders();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Pesanan dihapus")));
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Hapus", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _orders.isEmpty
          ? const Center(child: Text("Belum ada pesanan di keranjang."))
          : ListView.builder(
              itemCount: _orders.length,
              itemBuilder: (context, index) {
                final item = _orders[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.fastfood)),
                    title: Text(item.foodName,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("Catatan: ${item.note}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            // Navigasi ke Edit dan tunggu hasil kembali
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      EditOrderScreen(order: item)),
                            );
                            _refreshOrders();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _confirmDelete(item.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
