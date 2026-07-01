import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/order_repository.dart';
import '../widgets/common.dart';

class TambahScreen extends StatefulWidget {
  const TambahScreen({super.key});

  @override
  State<TambahScreen> createState() => _TambahScreenState();
}

class _TambahScreenState extends State<TambahScreen> {
  final _formKey = GlobalKey<FormState>();
  final namaCtrl = TextEditingController();
  final hpCtrl = TextEditingController();
  final beratCtrl = TextEditingController();
  String layanan = 'Cuci Kering';
  int total = 0;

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
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 5)),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Tambah Pesanan Offline',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary)),
                    const SizedBox(height: 24),
                    _label('Nama Pelanggan'),
                    _textField(namaCtrl, validator: (v) => v == null || v.isEmpty ? 'Wajib diisi' : null),
                    _label('No HP'),
                    _textField(hpCtrl,
                        keyboardType: TextInputType.phone,
                        validator: (v) => v == null || v.isEmpty ? 'Wajib diisi' : null),
                    _label('Jenis Laundry'),
                    _dropdown(),
                    _label('Berat Laundry (Kg)'),
                    _textField(
                      beratCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      onChanged: (_) => _hitungTotal(),
                      validator: (v) => v == null || v.isEmpty ? 'Wajib diisi' : null,
                    ),
                    _label('Total Harga'),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      margin: const EdgeInsets.only(top: 8, bottom: 20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0F2FE),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(formatRupiah(total),
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final berat = double.tryParse(beratCtrl.text) ?? 0;
                            final order = LaundryOrder(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              nama: namaCtrl.text,
                              noHp: hpCtrl.text,
                              layanan: layanan,
                              berat: berat,
                              totalHarga: total,
                              antarJemput: 'Tidak',
                              alamat: '-',
                              metodePembayaran: 'Cash',
                              statusPembayaran: 'Belum Bayar',
                              sumber: 'Offline',
                              status: 'Menunggu Penimbangan',
                              tanggal: DateTime.now(),
                            );
                            OrderRepository.instance.addOrder(order);
                            Navigator.pop(context);
                          }
                        },
                        child: const Text('Simpan Pesanan', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
      );

  Widget _textField(
    TextEditingController ctrl, {
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        keyboardType: keyboardType,
        validator: validator,
        onChanged: onChanged,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
          ),
        ),
      ),
    );
  }

  Widget _dropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFCCCCCC)),
          borderRadius: BorderRadius.circular(8),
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
              setState(() => layanan = v ?? 'Cuci Kering');
              _hitungTotal();
            },
          ),
        ),
      ),
    );
  }
}
