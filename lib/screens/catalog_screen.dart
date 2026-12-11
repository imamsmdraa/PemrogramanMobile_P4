// Langkah 5 — Halaman Katalog
// Memakai context.read karena hanya memanggil addItem,
// tanpa perlu dibangun ulang saat data berubah.
import 'package:flutter/material.dart';
// ============ SOAL 3 (Import package intl untuk format Rupiah) ============
import 'package:intl/intl.dart';
// ============ SOAL 3 selesai ================
import 'package:provider/provider.dart';

import '../models/item.dart';
import '../providers/cart_provider.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  static const List<Item> catalog = [
    Item(name: 'Laptop', price: 10000000),
    Item(name: 'Mouse', price: 200000),
    Item(name: 'Keyboard', price: 500000),
  ];

  @override
  Widget build(BuildContext context) {
    // ============ SOAL 3 (Inisialisasi formatter Rupiah) ============
    final rupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    // ============ SOAL 3 selesai ================

    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Barang'),
        actions: [
          // ============ SOAL 2 (Badge jumlah barang di AppBar CatalogScreen) ============
          Consumer<CartProvider>(
            builder: (context, cart, child) => IconButton(
              onPressed: () => Navigator.pushNamed(context, '/cart'),
              icon: Badge(
                isLabelVisible: cart.items.isNotEmpty,
                label: Text('${cart.items.length}'),
                child: const Icon(Icons.shopping_cart),
              ),
            ),
          ),
          // ============ SOAL 2 selesai ================
        ],
      ),
      body: ListView.builder(
        itemCount: catalog.length,
        itemBuilder: (context, index) {
          final item = catalog[index];
          return ListTile(
            title: Text(item.name),
            // ============ SOAL 3 (Format harga barang menjadi Rupiah) ============
            subtitle: Text(rupiah.format(item.price)),
            // ============ SOAL 3 selesai ================
            trailing: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                context.read<CartProvider>().addItem(item);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item.name} ditambahkan!')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
