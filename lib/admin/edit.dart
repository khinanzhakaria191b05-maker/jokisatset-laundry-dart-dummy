import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/order_repository.dart';
import '../widgets/common.dart';

class EditScreen extends StatefulWidget {
  final String orderId;
  const EditScreen({super.key, required this.orderId});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  final repo = OrderRepository.instance;
  late LaundryOrder order;

  final namaCtrl = TextEditingController();
  final hpCtrl = TextEditingController();
  final beratCtrl = TextEditingController();
  final alamatCtrl = TextEditingController();

  late String layanan;
  late String antarJemput;
  late String metodePembayaran;
  late String status;
  int total = 0;

  @override
  void initState() {
    super.initState();
    order = repo.getById(widget.orderId)!;
    namaCtrl.text = order.nama;
    hpCtrl.text = order.noHp;
    beratCtrl.text = order.berat.toString();
    alamatCtrl.text = order.alamat;
    layanan = order.layanan;
    antarJemput = order.antarJemput;
    metodePembayaran = order.metodePembayaran;
    status = order.status;
    total = order.totalHarga;
  }

  void _hitungTotal() {
    final berat = double.tryParse(beratCtrl.text) ?? 0;
    setState(() {
      total = LaundryOrder.hitungTotal(layanan, berat);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primary),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 5)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text('Edit Pesanan Laundry',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  const SizedBox(height: 24),
                  Align(alignment: Alignment.centerLeft, child: _label('Nama')),
                  _textField(namaCtrl),
                  Align(alignment: Alignment.centerLeft, child: _label('No HP')),
                  _textField(hpCtrl, keyboardType: TextInputType.phone),
                  Align(alignment: Alignment.centerLeft, child: _label('Jenis Laundry')),
                  _dropdownLayanan(),
                  Align(alignment: Alignment.centerLeft, child: _label('Berat (Kg)')),
                  _textField(beratCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      onChanged: (_) => _hitungTotal()),
                  Align(alignment: Alignment.centerLeft, child: _label('Total Harga')),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(top: 8, bottom: 20),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFDDDDDD)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(formatRupiah(total)),
                  ),
                  Align(alignment: Alignment.centerLeft, child: _label('Antar Jemput')),
                  _dropdownGeneric(
                    antarJemput,
                    const ['Ya', 'Tidak'],
                    (v) => setState(() => antarJemput = v),
                  ),
                  Align(alignment: Alignment.centerLeft, child: _label('Alamat')),
                  _textField(alamatCtrl, maxLines: 3),
                  Align(alignment: Alignment.centerLeft, child: _label('Metode Pembayaran')),
                  _dropdownGeneric(
                    metodePembayaran,
                    const ['Cash', 'Transfer Bank', 'QRIS'],
                    (v) => setState(() => metodePembayaran = v),
                  ),
                  Align(alignment: Alignment.centerLeft, child: _label('Status Laundry')),
                  _dropdownGeneric(
                    status,
                    const ['Menunggu Penimbangan', 'Diproses', 'Dicuci', 'Selesai'],
                    (v) => setState(() => status = v),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {
                        order.nama = namaCtrl.text;
                        order.noHp = hpCtrl.text;
                        order.layanan = layanan;
                        order.berat = double.tryParse(beratCtrl.text) ?? 0;
                        order.totalHarga = total;
                        order.antarJemput = antarJemput;
                        order.alamat = alamatCtrl.text;
                        order.metodePembayaran = metodePembayaran;
                        order.status = status;
                        repo.updateOrder(order);
                        Navigator.pop(context);
                      },
                      child: const Text('Update Pesanan', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 4, top: 4),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
      );

  Widget _textField(TextEditingController ctrl,
      {TextInputType? keyboardType, int maxLines = 1, void Function(String)? onChanged}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, top: 4),
      child: TextField(
        controller: ctrl,
        keyboardType: keyboardType,
        maxLines: maxLines,
        onChanged: onChanged,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
          ),
        ),
      ),
    );
  }

  Widget _dropdownLayanan() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16, top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFDDDDDD)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: layanan,
          isExpanded: true,
          items: const [
            DropdownMenuItem(value: 'Cuci Kering', child: Text('Cuci Kering')),
            DropdownMenuItem(value: 'Cuci Setrika', child: Text('Cuci Setrika')),
            DropdownMenuItem(value: 'Express Laundry', child: Text('Express Laundry')),
            DropdownMenuItem(value: 'Cuci Satuan', child: Text('Cuci Satuan')),
          ],
          onChanged: (v) {
            setState(() => layanan = v ?? layanan);
            _hitungTotal();
          },
        ),
      ),
    );
  }

  Widget _dropdownGeneric(String value, List<String> options, void Function(String) onChanged) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16, top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFDDDDDD)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: options.map((o) => DropdownMenuItem(value: o, child: Text(o))).toList(),
          onChanged: (v) => onChanged(v ?? value),
        ),
      ),
    );
  }
}
