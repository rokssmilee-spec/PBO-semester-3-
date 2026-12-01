
import 'produk.dart';

class ItemTransaksi {
  final Produk produk;
  final int jumlah;

  ItemTransaksi(this.produk, this.jumlah);

  double get subtotal => produk.harga * jumlah;

  @override
  String toString() {
    return '${produk.nama} x $jumlah = Rp${subtotal.toStringAsFixed(0)}';
  }
}
