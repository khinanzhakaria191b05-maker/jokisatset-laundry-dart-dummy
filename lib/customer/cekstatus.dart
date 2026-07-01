import 'package:flutter/material.dart';

const kBlue = Color(0xFF2563EB);
const kBlueLight = Color(0xFF60A5FA);
const kTextGray = Color(0xFF64748B);

class DummyOrder {
  final String nama;
  final String noHp;
  final String layanan;
  final int totalHarga;
  final String sumber;
  final String tanggal;
  final String antarJemput;
  final String alamat;
  final String metodePembayaran;
  final String statusPembayaran; // Belum Bayar, Menunggu Verifikasi, Lunas
  final String status; // Menunggu Penimbangan, Diproses, Dicuci, Selesai

  DummyOrder({
    required this.nama,
    required this.noHp,
    required this.layanan,
    required this.totalHarga,
    required this.sumber,
    required this.tanggal,
    required this.antarJemput,
    required this.alamat,
    required this.metodePembayaran,
    required this.statusPembayaran,
    required this.status,
  });
}

class StatusPage extends StatefulWidget {
  const StatusPage({super.key});

  @override
  State<StatusPage> createState() => _StatusPageState();
}

class _StatusPageState extends State<StatusPage> {
  final _hpController = TextEditingController();
  List<DummyOrder>? _orders;

  // Data dummy
  final List<DummyOrder> _dummyData = [
    DummyOrder(
      nama: 'Andi Pratama',
      noHp: '081234567890',
      layanan: 'Cuci Setrika',
      totalHarga: 50000,
      sumber: 'Aplikasi',
      tanggal: '28-06-2026 09:15',
      antarJemput: 'Jemput ke Rumah',
      alamat: 'Jl. Mawar No. 12, Bekasi',
      metodePembayaran: 'Transfer Bank',
      statusPembayaran: 'Lunas',
      status: 'Dicuci',
    ),
    DummyOrder(
      nama: 'Andi Pratama',
      noHp: '081234567890',
      layanan: 'Express Laundry',
      totalHarga: 75000,
      sumber: 'Website',
      tanggal: '25-06-2026 14:40',
      antarJemput: 'Datang ke Toko',
      alamat: '-',
      metodePembayaran: 'QRIS',
      statusPembayaran: 'Menunggu Verifikasi',
      status: 'Menunggu Penimbangan',
    ),
    DummyOrder(
      nama: 'Andi Pratama',
      noHp: '081234567890',
      layanan: 'Cuci Kering',
      totalHarga: 35000,
      sumber: 'Aplikasi',
      tanggal: '20-06-2026 10:00',
      antarJemput: 'Datang ke Toko',
      alamat: '-',
      metodePembayaran: 'Cash',
      statusPembayaran: 'Belum Bayar',
      status: 'Selesai',
    ),
  ];

  @override
  void dispose() {
    _hpController.dispose();
    super.dispose();
  }

  void _cekStatus() {
    // Simulasi pencarian dummy: tampilkan semua data dummy
    setState(() {
      _orders = _dummyData;
    });
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Menunggu Penimbangan':
        return const Color(0xFF6B7280);
      case 'Diproses':
        return Colors.orange;
      case 'Dicuci':
        return kBlue;
      case 'Selesai':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        backgroundColor: kBlue,
        foregroundColor: Colors.white,
        title: const Text('Cek Status Laundry'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 850),
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(color: kBlue.withOpacity(0.1), blurRadius: 40, offset: const Offset(0, 20)),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Cek Status Laundry',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: kBlue),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Pantau progres laundry Anda secara real-time',
                      style: TextStyle(color: kTextGray, fontSize: 15),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _hpController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: 'Masukkan nomor HP',
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: kBlue, width: 1.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _cekStatus,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kBlue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        child: const Text('Cek Status', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                      ),
                    ),
                    if (_orders != null) ...[
                      const SizedBox(height: 24),
                      ..._orders!.map((order) => _buildOrderCard(order)),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderCard(DummyOrder order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE2E8F0)),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 16, offset: const Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _infoRow('Nama', order.nama),
          _infoRow('No HP', order.noHp),
          _infoRow('Jenis Laundry', order.layanan),
          _infoRow('Total Harga', 'Rp ${_formatRupiah(order.totalHarga)}'),
          _infoRow('Sumber', order.sumber),
          _infoRow('Tanggal', order.tanggal),
          _infoRow('Antar Jemput', order.antarJemput),
          _infoRow('Alamat', order.alamat),
          _infoRow('Metode Pembayaran', order.metodePembayaran),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text('Status Pembayaran : ', style: TextStyle(fontWeight: FontWeight.bold)),
              _badge(order.statusPembayaran),
            ],
          ),
          if (order.statusPembayaran == 'Belum Bayar') ...[
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Konfirmasi pembayaran (dummy) terkirim')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kBlue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Saya Sudah Bayar', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            children: [
              const Text('Status : ', style: TextStyle(fontWeight: FontWeight.bold)),
              _badge(order.status),
            ],
          ),
          const SizedBox(height: 14),
          _buildTimeline(order.status),
          const Divider(height: 30),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(color: Colors.black, fontSize: 14.5),
          children: [
            TextSpan(text: '$label : ', style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }

  Widget _badge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFDBEAFE),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(color: kBlue, fontWeight: FontWeight.w600, fontSize: 13)),
    );
  }

  Widget _buildTimeline(String status) {
    final steps = ['Pesanan Masuk', 'Diproses', 'Dicuci', 'Selesai'];
    final order = ['Menunggu Penimbangan', 'Diproses', 'Dicuci', 'Selesai'];
    final currentIndex = order.indexOf(status);

    return Column(
      children: List.generate(steps.length, (i) {
        final active = i <= currentIndex;
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: active ? const Color(0xFFDBEAFE) : const Color(0xFFE5E7EB),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '✓ ${steps[i]}',
            style: TextStyle(
              color: active ? kBlue : const Color(0xFF6B7280),
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      }),
    );
  }

  String _formatRupiah(int value) {
    final str = value.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i != 0 && (str.length - i) % 3 == 0) buffer.write('.');
      buffer.write(str[i]);
    }
    return buffer.toString();
  }
}