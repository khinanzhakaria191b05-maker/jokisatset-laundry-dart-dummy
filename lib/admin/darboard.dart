import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/order_repository.dart';
import '../widgets/common.dart';
import './tambah.dart';
import './edit.dart';
import './invoice.dart';
import '../login-register/login.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final repo = OrderRepository.instance;
  String search = '';
  String filterStatus = '';

  @override
  void initState() {
    super.initState();
    repo.addListener(_onChange);
  }

  @override
  void dispose() {
    repo.removeListener(_onChange);
    super.dispose();
  }

  void _onChange() => setState(() {});

  List<LaundryOrder> get filteredOrders {
    return repo.orders.where((o) {
      final matchSearch = search.isEmpty ||
          o.nama.toLowerCase().contains(search.toLowerCase()) ||
          o.noHp.toLowerCase().contains(search.toLowerCase()) ||
          o.layanan.toLowerCase().contains(search.toLowerCase());
      final matchStatus = filterStatus.isEmpty || o.status == filterStatus;
      return matchSearch && matchStatus;
    }).toList();
  }

  void _hapus(LaundryOrder order) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi'),
        content: const Text('Yakin ingin menghapus pesanan ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              repo.deleteOrder(order.id);
              Navigator.pop(ctx);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  void _handleLogout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  Widget _buildCard(
    String title,
    String value, {
    Color? valueColor,
    double fontSize = 32,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFCBD5E1),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? AppColors.primary,
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final orders = filteredOrders;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // Navbar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(20),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Laundry Admin Surya Aneka',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.text,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    onPressed: _handleLogout,
                    child: const Text('Logout'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tambah button + filter
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF22C55E),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const TambahScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            '+ Tambah Pesanan Offline',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFFDDDDDD)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: filterStatus,
                              items: const [
                                DropdownMenuItem(
                                  value: '',
                                  child: Text('Semua Status'),
                                ),
                                DropdownMenuItem(
                                  value: 'Diproses',
                                  child: Text('Diproses'),
                                ),
                                DropdownMenuItem(
                                  value: 'Dicuci',
                                  child: Text('Dicuci'),
                                ),
                                DropdownMenuItem(
                                  value: 'Selesai',
                                  child: Text('Selesai'),
                                ),
                              ],
                              onChanged: (v) =>
                                  setState(() => filterStatus = v ?? ''),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Search
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Cari nama / nomor HP / layanan',
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 14,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5),
                                borderSide: const BorderSide(
                                  color: Color(0xFFCCCCCC),
                                ),
                              ),
                            ),
                            onChanged: (v) => setState(() => search = v),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text('Cari'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Cards grid
                    LayoutBuilder(
                      builder: (context, constraints) {
                        int crossAxisCount =
                            (constraints.maxWidth / 220).floor().clamp(1, 6);
                        return GridView.count(
                          crossAxisCount: crossAxisCount,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 1.6,
                          children: [
                            _buildCard('Total Pesanan', '${repo.totalPesanan}'),
                            _buildCard(
                              'Status Selesai',
                              '${repo.statusSelesai}',
                            ),
                            _buildCard(
                              'Status Diproses',
                              '${repo.statusDiproses}',
                            ),
                            _buildCard(
                              'Total Pendapatan',
                              formatRupiah(repo.totalPendapatan),
                              fontSize: 20,
                            ),
                            _buildCard(
                              'Pendapatan Hari Ini',
                              formatRupiah(repo.pendapatanHariIni),
                              fontSize: 20,
                            ),
                            _buildCard(
                              'Pendapatan Bulan Ini',
                              formatRupiah(repo.pendapatanBulanIni),
                              fontSize: 20,
                            ),
                            _buildCard(
                              '🔔 Menunggu Verifikasi',
                              '${repo.menungguVerifikasi}',
                              valueColor: AppColors.orange,
                              fontSize: 32,
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    // Table
                    // Table / List
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isNarrow = constraints.maxWidth < 700;

                        if (isNarrow) {
                          return Column(
                            children: List.generate(orders.length, (i) {
                              final o = orders[i];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 14),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.08),
                                      blurRadius: 20,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Header
                                    Container(
                                      padding: const EdgeInsets.fromLTRB(
                                          16, 14, 16, 14),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF8FAFC),
                                        borderRadius:
                                            const BorderRadius.vertical(
                                                top: Radius.circular(16)),
                                        border: const Border(
                                          bottom: BorderSide(
                                              color: Color(0xFFEEEEEE)),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Row(
                                              children: [
                                                Container(
                                                  width: 28,
                                                  height: 28,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color: AppColors.primary
                                                        .withOpacity(0.1),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                  ),
                                                  child: Text(
                                                    '${i + 1}',
                                                    style: const TextStyle(
                                                      color: AppColors.primary,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                Expanded(
                                                  child: Text(
                                                    o.nama,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 16,
                                                    ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          StatusBadge(text: o.status),
                                        ],
                                      ),
                                    ),
                                    // Info grid
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          16, 14, 16, 6),
                                      child: Wrap(
                                        runSpacing: 10,
                                        children: [
                                          _infoItem('No HP', o.noHp),
                                          _infoItem('Layanan', o.layanan),
                                          _infoItem('Berat', '${o.berat} Kg'),
                                          _infoItem('Total',
                                              formatRupiah(o.totalHarga),
                                              bold: true),
                                        ],
                                      ),
                                    ),
                                    const Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 16),
                                      child: Divider(height: 1),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          16, 12, 16, 12),
                                      child: Wrap(
                                        spacing: 16,
                                        runSpacing: 10,
                                        children: [
                                          _badgeItem(
                                              'Antar Jemput', o.antarJemput),
                                          _badgeItem(
                                            'Bayar',
                                            o.statusPembayaran == 'Lunas'
                                                ? 'Lunas'
                                                : o.statusPembayaran,
                                          ),
                                          _badgeItem('Sumber', o.sumber),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          16, 0, 16, 16),
                                      child: Text(
                                        'Metode: ${o.metodePembayaran}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF6B7280),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.fromLTRB(
                                          16, 0, 16, 16),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: _actionBtnFull(
                                                'Edit', AppColors.primary,
                                                () async {
                                              await Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (_) => EditScreen(
                                                        orderId: o.id)),
                                              );
                                            }),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: _actionBtnFull(
                                                'Invoice', Colors.black, () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (_) =>
                                                        InvoiceScreen(
                                                            orderId: o.id)),
                                              );
                                            }),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: _actionBtnFull('Hapus',
                                                AppColors.red, () => _hapus(o)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (o.statusPembayaran ==
                                        'Menunggu Verifikasi')
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                            16, 0, 16, 16),
                                        child: SizedBox(
                                          width: double.infinity,
                                          child: _actionBtnFull(
                                              '✓ Verifikasi Pembayaran',
                                              AppColors.green, () {
                                            o.statusPembayaran = 'Lunas';
                                            repo.updateOrder(o);
                                          }),
                                        ),
                                      ),
                                  ],
                                ),
                              );
                            }),
                          );
                        }

                        // Tampilan Tabel untuk layar lebar
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 20,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: DataTable(
                              headingRowColor:
                                  WidgetStateProperty.all(AppColors.primary),
                              headingTextStyle: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              columns: const [
                                DataColumn(label: Text('No')),
                                DataColumn(label: Text('Nama')),
                                DataColumn(label: Text('No HP')),
                                DataColumn(label: Text('Layanan')),
                                DataColumn(label: Text('Berat')),
                                DataColumn(label: Text('Total Harga')),
                                DataColumn(label: Text('Antar Jemput')),
                                DataColumn(label: Text('Pembayaran')),
                                DataColumn(label: Text('Status Bayar')),
                                DataColumn(label: Text('Sumber')),
                                DataColumn(label: Text('Status')),
                                DataColumn(label: Text('Aksi')),
                              ],
                              rows: List.generate(orders.length, (i) {
                                final o = orders[i];
                                return DataRow(
                                  cells: [
                                    DataCell(Text('${i + 1}')),
                                    DataCell(Text(o.nama)),
                                    DataCell(Text(o.noHp)),
                                    DataCell(Text(o.layanan)),
                                    DataCell(Text('${o.berat} Kg')),
                                    DataCell(Text(formatRupiah(o.totalHarga))),
                                    DataCell(StatusBadge(text: o.antarJemput)),
                                    DataCell(Text(o.metodePembayaran)),
                                    DataCell(
                                      StatusBadge(
                                        text: o.statusPembayaran == 'Lunas'
                                            ? 'Lunas'
                                            : o.statusPembayaran,
                                      ),
                                    ),
                                    DataCell(StatusBadge(text: o.sumber)),
                                    DataCell(StatusBadge(text: o.status)),
                                    DataCell(
                                      Wrap(
                                        spacing: 4,
                                        runSpacing: 4,
                                        children: [
                                          _actionBtn('Edit', AppColors.primary,
                                              () async {
                                            await Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (_) => EditScreen(
                                                      orderId: o.id)),
                                            );
                                          }),
                                          _actionBtn('Invoice', Colors.black,
                                              () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (_) => InvoiceScreen(
                                                      orderId: o.id)),
                                            );
                                          }),
                                          if (o.statusPembayaran ==
                                              'Menunggu Verifikasi')
                                            _actionBtn(
                                                'Verifikasi', AppColors.green,
                                                () {
                                              o.statusPembayaran = 'Lunas';
                                              repo.updateOrder(o);
                                            }),
                                          _actionBtn('Hapus', AppColors.red,
                                              () => _hapus(o)),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoItem(String label, String value, {bool bold = false}) {
    return SizedBox(
      width: 150,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
          const SizedBox(height: 2),
          Text(value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: bold ? FontWeight.bold : FontWeight.w500,
                color: bold ? AppColors.primary : const Color(0xFF111827),
              )),
        ],
      ),
    );
  }

  Widget _badgeItem(String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('$label: ',
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
        StatusBadge(text: value),
      ],
    );
  }

  Widget _actionBtnFull(String label, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
              color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _actionBtn(String label, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ),
    );
  }
}
