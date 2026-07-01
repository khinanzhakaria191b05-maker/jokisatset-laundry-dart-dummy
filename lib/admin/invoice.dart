import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/order_repository.dart';
import '../widgets/common.dart';

class InvoiceScreen extends StatelessWidget {
  final String orderId;
  const InvoiceScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final order = OrderRepository.instance.getById(orderId);

    if (order == null) {
      return const Scaffold(body: Center(child: Text('Pesanan tidak ditemukan')));
    }

    final tanggal = DateFormat('d MMM yyyy').format(order.tanggal);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8FAFC),
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primary),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              children: [
                const Text(
                  'INVOICE LAUNDRY SURYA CITRA',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 5)),
                    ],
                  ),
                  child: Column(
                    children: [
                      _row('Nama', order.nama),
                      _row('No HP', order.noHp),
                      _row('Jenis Laundry', order.layanan),
                      _row('Antar Jemput', order.antarJemput),
                      _row('Alamat', order.alamat),
                      _row('Metode Pembayaran', order.metodePembayaran),
                      _rowWidget('Status', StatusBadge(text: order.status)),
                      _row('Tanggal', tanggal),
                      _row('Berat', '${order.berat} Kg'),
                      _row('Total Harga', formatRupiah(order.totalHarga), isLast: true),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Terima kasih telah menggunakan Laundry Surya Citra',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool isLast = false}) {
    return _rowWidget(label, Text(value), isLast: isLast);
  }

  Widget _rowWidget(String label, Widget valueWidget, {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 150,
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Expanded(child: valueWidget),
        ],
      ),
    );
  }
}
