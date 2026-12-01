
import 'exceptions.dart';

abstract class Produk {
  final String kode;
  String nama;
  String kategori;
  double _harga;
  int _stok;
  bool tersedia;

  String? catatan;
  DateTime? waktuRestockTerakhir;

  Produk(
      this.kode,
      this.nama,
      this.kategori,
      this._harga,
      this._stok,
      ) : tersedia = _stok > 0;

  Produk.baru(
      String kode,
      String nama,
      String kategori,
      double harga,
      ) : this(kode, nama, kategori, harga, 0);

  Produk.restok(
      String kode,
      String nama,
      String kategori,
      double harga,
      int stokAwal,
      ) : this(kode, nama, kategori, harga, stokAwal);

  double get harga => _harga;

  set harga(double nilai) {
    if (nilai < 0) {
      throw ArgumentError('Harga tidak boleh negatif');
    }
    _harga = nilai;
  }

  int get stok => _stok;

  String tampilkanInfo(String prefix) =>
      '$prefix$nama - Rp${_harga.toStringAsFixed(0)}';

  void tambahStok(int jumlah, [String? catatan]) {
    _stok += jumlah;
    tersedia = _stok > 0;
    waktuRestockTerakhir = DateTime.now();

    if (catatan != null) {
      this.catatan = catatan;
    }
  }

  void kurangiStok(int jumlah) {
    if (jumlah > _stok) {
      throw StokTidakCukupException(
        'Stok $nama tidak cukup (tersedia: $_stok, diminta: $jumlah)',
      );
    }

    _stok -= jumlah;
    tersedia = _stok > 0;
  }

  void aturDiskon({required double persen, String? alasan}) {
    _harga = _harga - (_harga * persen / 100);
    print('Diskon $persen% ${alasan ?? ""}');
  }

  String cetakStruk({bool includeDiskon = false}) {
    return 'Produk: $nama, Harga: Rp${_harga.toStringAsFixed(0)}, Stok: $_stok';
  }

  double hitungPajak();
}
