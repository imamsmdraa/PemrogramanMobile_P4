// Langkah 6 — Halaman Keranjang
// Halaman ini harus bereaksi saat data berubah, sehingga memakai Consumer.
import 'package:flutter/material.dart';
// ============ SOAL 3 (Import package intl untuk format Rupiah) ============
import 'package:intl/intl.dart';
// ============ SOAL 3 selesai ================
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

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
      appBar: AppBar(title: const Text('Keranjang Saya')),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          return Column(
            children: [
              Expanded(
                child: cart.items.isEmpty
                    ? const Center(child: Text('Keranjang kosong'))
                    : ListView.builder(
                        itemCount: cart.items.length,
                        itemBuilder: (context, index) {
                          final item = cart.items[index];
                          return ListTile(
                            title: Text(item.name),
                            // ============ SOAL 3 (Format harga item di keranjang menjadi Rupiah) ============
                            subtitle: Text(rupiah.format(item.price)),
                            // ============ SOAL 3 selesai ================
                            // ============ SOAL 1 (Hapus per item - tombol hapus di CartScreen) ============
                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () => cart.removeItem(item),
                            ),
                            // ============ SOAL 1 selesai ================
                          );
                        },
                      ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // ============ SOAL 3 (Format total harga menjadi Rupiah) ============
                    Text(
                      'Total: ${rupiah.format(cart.totalPrice)}',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    // ============ SOAL 3 selesai ================
                    FilledButton(
                      onPressed: cart.items.isEmpty ? null : cart.clearCart,
                      child: const Text('Checkout'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
