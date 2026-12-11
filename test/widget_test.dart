import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import 'package:state_management_demo/main.dart';
import 'package:state_management_demo/providers/cart_provider.dart';

void main() {
  testWidgets('Tambah barang lalu checkout mengosongkan keranjang',
      (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ));

    await tester.tap(find.byIcon(Icons.add).first); // tambah Laptop
    await tester.pumpAndSettle(); // animasi SnackBar muncul
    await tester.pump(const Duration(seconds: 5)); // tunggu SnackBar hilang
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    expect(find.text('Laptop'), findsOneWidget);
    await tester.tap(find.text('Checkout'));
    await tester.pump();
    expect(find.text('Keranjang kosong'), findsOneWidget);
  });

  // ============ SOAL 1, 2, 3 (Test hapus item, badge, dan format Rupiah) ============
  testWidgets(
      'Badge bertambah, harga terformat Rupiah, dan tombol hapus menghapus item',
      (tester) async {
    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ));

    // Pastikan harga di katalog sudah terformat Rupiah (SOAL 3)
    expect(find.text('Rp 10.000.000'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add).first); // tambah Laptop
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Pastikan badge menampilkan angka 1 (SOAL 2)
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    // Pastikan harga item dan total di keranjang terformat Rupiah (SOAL 3)
    expect(find.text('Rp 10.000.000'), findsOneWidget);
    expect(find.text('Total: Rp 10.000.000'), findsOneWidget);

    // Hapus item dengan tombol tempat sampah (SOAL 1)
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();

    expect(find.text('Keranjang kosong'), findsOneWidget);
    expect(find.text('Total: Rp 0'), findsOneWidget);
  });
  // ============ SOAL 1, 2, 3 selesai ================
}
