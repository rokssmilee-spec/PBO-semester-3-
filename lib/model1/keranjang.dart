
import 'produk.dart';
import 'item_transaksi.dart';
import 'transaksi.dart';
import 'exceptions.dart';

class Keranjang {
  final List<ItemTransaksi> _items = [];

  List<ItemTransaksi> get items => List.unmodifiable(_items);

  void tambahItem(Produk produk, int jumlah) {
    if (jumlah <= 0) {
      throw ArgumentError('Jumlah harus lebih dari 0');
    }

    if (jumlah > produk.stok) {
      throw StokTidakCukupException(
        'Stok ${produk.nama} tidak mencukupi',
      );
    }

    _items.add(ItemTransaksi(produk, jumlah));
  }

  double get total =>
      _items.fold(0.0, (sum, item) => sum + item.subtotal);

  Transaksi checkout(String idTransaksi) {
    if (_items.isEmpty) {
      throw KeranjangKosongException('Keranjang masih kosong');
    }

    for (final item in _items) {
      if (item.jumlah > item.produk.stok) {
        throw StokTidakCukupException(
          'Stok ${item.produk.nama} tidak cukup',
        );
      }
    }

    for (final item in _items) {
      item.produk.kurangiStok(item.jumlah);
    }

    final transaksi = Transaksi(idTransaksi);
    for (final item in _items) {
      transaksi.tambahItem(item.produk, item.jumlah);
    }

    _items.clear();
    return transaksi;
  }

  void kosongkan() {
    _items.clear();
  }
}
