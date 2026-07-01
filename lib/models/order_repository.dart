import 'package:flutter/foundation.dart';
import 'order.dart';

class OrderRepository extends ChangeNotifier {
  OrderRepository._internal() {
    _orders.addAll([
      LaundryOrder(
        id: '1',
        nama: 'khinan zhakaria',
        noHp: '087776010440',
        layanan: 'Cuci Setrika',
        berat: 100,
        totalHarga: 1000000,
        antarJemput: 'Ya',
        alamat: 'villa mutiara gading 2',
        metodePembayaran: 'QRIS',
        statusPembayaran: 'Belum Bayar',
        sumber: 'Online',
        status: 'Diproses',
        tanggal: DateTime.now(),
      ),
      LaundryOrder(
        id: '2',
        nama: 'jojo',
        noHp: '1212121212',
        layanan: 'Cuci Setrika',
        berat: 0,
        totalHarga: 0,
        antarJemput: 'Tidak',
        alamat: '-',
        metodePembayaran: 'QRIS',
        statusPembayaran: 'Belum Bayar',
        sumber: 'Online',
        status: 'Menunggu Penimbangan',
        tanggal: DateTime.now(),
      ),
      LaundryOrder(
        id: '3',
        nama: 'bagas',
        noHp: '0899854687',
        layanan: 'Cuci Satuan',
        berat: 21,
        totalHarga: 20000,
        antarJemput: 'Ya',
        alamat: '-',
        metodePembayaran: 'Transfer Bank',
        statusPembayaran: 'Belum Bayar',
        sumber: 'Online',
        status: 'Dicuci',
        tanggal: DateTime.now(),
      ),
      LaundryOrder(
        id: '4',
        nama: 'ihkwan',
        noHp: '1208445896254',
        layanan: 'Express Laundry',
        berat: 100,
        totalHarga: 1500000,
        antarJemput: 'Ya',
        alamat: '-',
        metodePembayaran: 'QRIS',
        statusPembayaran: 'Belum Bayar',
        sumber: 'Online',
        status: 'Selesai',
        tanggal: DateTime.now(),
      ),
    ]);
  }

  static final OrderRepository instance = OrderRepository._internal();

  final List<LaundryOrder> _orders = [];

  List<LaundryOrder> get orders => List.unmodifiable(_orders);

  int get totalPesanan => _orders.length;

  int get statusSelesai =>
      _orders.where((o) => o.status == 'Selesai').length;

  int get statusDiproses =>
      _orders.where((o) => o.status == 'Diproses').length;

  int get totalPendapatan =>
      _orders.fold(0, (sum, o) => sum + o.totalHarga);

  int get pendapatanHariIni {
    final now = DateTime.now();
    return _orders
        .where((o) =>
            o.tanggal.year == now.year &&
            o.tanggal.month == now.month &&
            o.tanggal.day == now.day)
        .fold(0, (sum, o) => sum + o.totalHarga);
  }

  int get pendapatanBulanIni {
    final now = DateTime.now();
    return _orders
        .where((o) => o.tanggal.year == now.year && o.tanggal.month == now.month)
        .fold(0, (sum, o) => sum + o.totalHarga);
  }

  int get menungguVerifikasi =>
      _orders.where((o) => o.statusPembayaran == 'Menunggu Verifikasi').length;

  void addOrder(LaundryOrder order) {
    _orders.add(order);
    notifyListeners();
  }

  void updateOrder(LaundryOrder order) {
    final idx = _orders.indexWhere((o) => o.id == order.id);
    if (idx != -1) {
      _orders[idx] = order;
      notifyListeners();
    }
  }

  void deleteOrder(String id) {
    _orders.removeWhere((o) => o.id == id);
    notifyListeners();
  }

  LaundryOrder? getById(String id) {
    try {
      return _orders.firstWhere((o) => o.id == id);
    } catch (_) {
      return null;
    }
  }
}
