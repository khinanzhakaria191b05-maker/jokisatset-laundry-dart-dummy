class LaundryOrder {
  String id;
  String nama;
  String noHp;
  String layanan;
  double berat;
  int totalHarga;
  String antarJemput;
  String alamat;
  String metodePembayaran;
  String statusPembayaran;
  String sumber;
  String status;
  DateTime tanggal;

  LaundryOrder({
    required this.id,
    required this.nama,
    required this.noHp,
    required this.layanan,
    required this.berat,
    required this.totalHarga,
    required this.antarJemput,
    required this.alamat,
    required this.metodePembayaran,
    required this.statusPembayaran,
    required this.sumber,
    required this.status,
    required this.tanggal,
  });

  static int hitungTotal(String layanan, double berat) {
    switch (layanan) {
      case 'Cuci Kering':
        return (berat * 7000).round();
      case 'Cuci Setrika':
        return (berat * 10000).round();
      case 'Express Laundry':
        return (berat * 15000).round();
      case 'Cuci Satuan':
        return 20000;
      default:
        return 0;
    }
  }
}
