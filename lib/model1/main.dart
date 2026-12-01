
import 'produk.dart';
import 'produk_makanan.dart';
import 'produk_minuman.dart';
import 'keranjang.dart';
import 'exceptions.dart';

void main() {
  print('=== PRAKTIKUM PERTEMUAN 10 ===');

  final makanan = ProdukMakanan.restok(
    'MKN001',
    'Nasi Goreng',
    15000,
    5,
  );

  final minuman = ProdukMinuman.restok(
    'MNM001',
    'Es Teh',
    5000,
    3,
  );

  final keranjang = Keranjang();

  try {
    keranjang.tambahItem(makanan, 2);
    keranjang.tambahItem(minuman, 1);

    print('Total belanja: Rp${keranjang.total}');

    final transaksi = keranjang.checkout('TRX001');
    print(transaksi.cetakStruk());

    print('Sisa stok makanan: ${makanan.stok}');
    print('Sisa stok minuman: ${minuman.stok}');
  } catch (e) {
    print('Terjadi kesalahan: $e');
  } finally {
    print('Proses praktikum selesai.');
  }

  print('\n=== TES KERANJANG KOSONG ===');

  try {
    final keranjangKosong = Keranjang();
    keranjangKosong.checkout('TRX002');
  } catch (e) {
    print('Error tertangkap: $e');
  }
}
