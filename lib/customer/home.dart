import 'package:flutter/material.dart';
import './cekstatus.dart';
import '../login-register/login.dart';

const kBlue = Color(0xFF2563EB);
const kBlueDark = Color(0xFF1D4ED8);
const kBlueLight = Color(0xFF60A5FA);
const kBg = Color(0xFFF8FAFC);
const kTextDark = Color(0xFF0F172A);
const kTextGray = Color(0xFF64748B);

class LaundryService {
  final String imagePath;
  final String name;
  final String desc;
  final String price;
  final String tag;

  LaundryService({
    required this.imagePath,
    required this.name,
    required this.desc,
    required this.price,
    required this.tag,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _hpController = TextEditingController();
  final _alamatController = TextEditingController();

  String _layanan = 'Cuci Kering';
  String _antarJemput = 'Datang Langsung';
  String _metodePembayaran = 'Cash';
  String? _bank;

  final List<LaundryService> _services = [
    LaundryService(
      imagePath: 'assets/images/cucikering.png',
      name: 'Cuci Kering',
      desc: 'Pakaian dicuci bersih tanpa setrika.',
      price: 'Rp 7.000 / Kg',
      tag: 'Layanan Terbaik',
    ),
    LaundryService(
      imagePath: 'assets/images/cucisetrika.png',
      name: 'Cuci Setrika',
      desc: 'Pakaian dicuci dan disetrika rapi.',
      price: 'Rp 10.000 / Kg',
      tag: 'Paling Favorit',
    ),
    LaundryService(
      imagePath: 'assets/images/expres.png',
      name: 'Express Laundry',
      desc: 'Laundry cepat selesai dalam 24 jam.',
      price: 'Rp 15.000 / Kg',
      tag: 'Proses Cepat',
    ),
    LaundryService(
      imagePath: 'assets/images/baju.png',
      name: 'Cuci Satuan',
      desc:
          'Cocok untuk mencuci sepatu, tas, jaket, boneka dan item tertentu lainnya.',
      price: 'Rp 20.000 / Item',
      tag: 'Cuci Item',
    ),
  ];

  @override
  void dispose() {
    _namaController.dispose();
    _hpController.dispose();
    _alamatController.dispose();
    super.dispose();
  }

  void _handleLogout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  void _handlePesan() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            'Pesanan (dummy) atas nama ${_namaController.text} berhasil dibuat!'),
        backgroundColor: kBlue,
      ),
    );
    _formKey.currentState!.reset();
    _namaController.clear();
    _hpController.clear();
    _alamatController.clear();
    setState(() {
      _layanan = 'Cuci Kering';
      _antarJemput = 'Datang Langsung';
      _metodePembayaran = 'Cash';
      _bank = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildNavbar(),
              _buildHero(context),
              _buildLayanan(context),
              _buildFormPemesanan(context),
              _buildKontak(),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- NAVBAR ----------------
  Widget _buildNavbar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [kBlueDark, kBlue],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Laundry Surya Aneka',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 18,
            runSpacing: 8,
            children: [
              _navLink('Home', () {}),
              _navLink('Layanan', () {}),
              _navLink('Status', () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StatusPage()),
                );
              }),
              _navLink('Kontak', () {}),
              GestureDetector(
                onTap: _handleLogout,
                child: const Text(
                  'Logout',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _navLink(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }

  // ---------------- HERO ----------------
  Widget _buildHero(BuildContext context) {
    return Container(
      width: double.infinity,
      color: kBg,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFDBEAFE),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Text(
              'Laundry Terpercaya',
              style: TextStyle(color: kBlue, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Laundry Modern\nCepat & Bersih\nSetiap Hari',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: kTextDark,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Solusi laundry terbaik dengan proses cepat, harga terjangkau dan kualitas premium.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: kTextGray, height: 1.6),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: kBlue,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child:
                    const Text('Lihat Layanan', style: TextStyle(fontSize: 16)),
              ),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: kBlue,
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFFDBEAFE), width: 2),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child:
                    const Text('Hubungi Kami', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
          const SizedBox(height: 30),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              'https://images.unsplash.com/photo-1521656693074-0ef32e80a5d5?q=80&w=1200',
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => Container(
                height: 220,
                color: const Color(0xFFE2E8F0),
                child: const Icon(Icons.local_laundry_service,
                    size: 60, color: kBlue),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- LAYANAN ----------------
  Widget _buildLayanan(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
      child: Column(
        children: [
          const Text(
            'Layanan Kami',
            style: TextStyle(
                fontSize: 28, fontWeight: FontWeight.w700, color: kTextDark),
          ),
          const SizedBox(height: 30),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 700;
              final crossAxisCount =
                  isWide ? 4 : (constraints.maxWidth > 450 ? 2 : 1);
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _services.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 0.78,
                ),
                itemBuilder: (context, index) =>
                    _buildServiceCard(_services[index]),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(LaundryService service) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            service.imagePath,
            height: 60,
            width: 60,
            fit: BoxFit.contain,
          ),
          Text(
            service.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 17, fontWeight: FontWeight.w600, color: kTextDark),
          ),
          const SizedBox(height: 8),
          Text(
            service.desc,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12.5, color: Colors.grey),
          ),
          const SizedBox(height: 10),
          Text(
            service.price,
            style: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.w700, color: kBlue),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() => _layanan = service.name);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${service.name} dipilih')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(service.tag, style: const TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- FORM PEMESANAN ----------------
  Widget _buildFormPemesanan(BuildContext context) {
    return Container(
      width: double.infinity,
      color: kBg,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 50),
      child: Column(
        children: [
          const Text(
            'Form Pemesanan Laundry',
            style: TextStyle(
                fontSize: 26, fontWeight: FontWeight.w700, color: kTextDark),
          ),
          const SizedBox(height: 8),
          Container(
              width: 70,
              height: 4,
              decoration: BoxDecoration(
                  color: kBlue, borderRadius: BorderRadius.circular(50))),
          const SizedBox(height: 30),
          Container(
            constraints: const BoxConstraints(maxWidth: 700),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                    color: kBlue.withOpacity(0.1),
                    blurRadius: 30,
                    offset: const Offset(0, 15))
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _labeledField(
                    label: 'Nama Lengkap',
                    child: TextFormField(
                      controller: _namaController,
                      decoration: _inputDecoration('Masukkan nama lengkap'),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Nama wajib diisi' : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _labeledField(
                    label: 'Nomor HP',
                    child: TextFormField(
                      controller: _hpController,
                      keyboardType: TextInputType.phone,
                      decoration: _inputDecoration('Masukkan nomor HP'),
                      validator: (v) => (v == null || v.isEmpty)
                          ? 'Nomor HP wajib diisi'
                          : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _labeledField(
                    label: 'Jenis Laundry',
                    child: DropdownButtonFormField<String>(
                      value: _layanan,
                      decoration: _inputDecoration(null),
                      items: _services
                          .map((s) => DropdownMenuItem(
                              value: s.name, child: Text(s.name)))
                          .toList(),
                      onChanged: (v) => setState(() => _layanan = v!),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _labeledField(
                    label: 'Pengambilan Laundry',
                    child: DropdownButtonFormField<String>(
                      value: _antarJemput,
                      decoration: _inputDecoration(null),
                      items: const [
                        DropdownMenuItem(
                            value: 'Datang Langsung',
                            child: Text('Datang Langsung ke Toko')),
                        DropdownMenuItem(
                            value: 'Jemput ke Rumah',
                            child: Text('Jemput ke Rumah')),
                      ],
                      onChanged: (v) => setState(() => _antarJemput = v!),
                    ),
                  ),
                  if (_antarJemput == 'Jemput ke Rumah') ...[
                    const SizedBox(height: 16),
                    _labeledField(
                      label: 'Alamat Penjemputan',
                      child: TextFormField(
                        controller: _alamatController,
                        maxLines: 3,
                        decoration: _inputDecoration('Masukkan alamat lengkap'),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  _labeledField(
                    label: 'Metode Pembayaran',
                    child: DropdownButtonFormField<String>(
                      value: _metodePembayaran,
                      decoration: _inputDecoration(null),
                      items: const [
                        DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                        DropdownMenuItem(
                            value: 'Transfer Bank',
                            child: Text('Transfer Bank')),
                        DropdownMenuItem(value: 'QRIS', child: Text('QRIS')),
                      ],
                      onChanged: (v) => setState(() {
                        _metodePembayaran = v!;
                        _bank = null;
                      }),
                    ),
                  ),
                  if (_metodePembayaran == 'Transfer Bank') ...[
                    const SizedBox(height: 16),
                    _labeledField(
                      label: 'Pilih Bank',
                      child: DropdownButtonFormField<String>(
                        value: _bank,
                        decoration: _inputDecoration('-- Pilih Bank --'),
                        items: const [
                          DropdownMenuItem(value: 'BCA', child: Text('BCA')),
                          DropdownMenuItem(value: 'BRI', child: Text('BRI')),
                          DropdownMenuItem(value: 'BNI', child: Text('BNI')),
                          DropdownMenuItem(
                              value: 'Mandiri', child: Text('Mandiri')),
                        ],
                        onChanged: (v) => setState(() => _bank = v),
                      ),
                    ),
                    if (_bank != null) ...[
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                            color: kBg,
                            borderRadius: BorderRadius.circular(12)),
                        child: Text(
                          '$_bank Virtual Account\n8808${_bank.hashCode.abs() % 1000000000}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ],
                  if (_metodePembayaran == 'QRIS') ...[
                    const SizedBox(height: 16),
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                          color: kBg, borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.qr_code, size: 60, color: kBlue),
                    ),
                  ],
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _handlePesan,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                      ),
                      child: const Text(
                        'Pesan Sekarang',
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _labeledField({required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style:
                const TextStyle(fontWeight: FontWeight.w600, color: kTextDark)),
        const SizedBox(height: 8),
        child,
      ],
    );
  }

  InputDecoration _inputDecoration(String? hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFDBEAFE)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFDBEAFE)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: kBlue, width: 1.5),
      ),
    );
  }

  // ---------------- KONTAK ----------------
  Widget _buildKontak() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [kBlue, kBlueLight]),
      ),
      child: Column(
        children: [
          const Text(
            'Hubungi Kami',
            style: TextStyle(
                fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white),
          ),
          const SizedBox(height: 6),
          const Text(
            'Siap membantu kebutuhan laundry Anda setiap hari',
            style: TextStyle(fontSize: 15, color: Colors.white70),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [
              _contactCard(Icons.phone, 'Telepon', '0888-9274-8243'),
              _contactCard(Icons.location_on, 'Lokasi', 'Bekasi, Indonesia'),
              _contactCard(Icons.email, 'Email', 'suryaaneka@gmail.com'),
            ],
          ),
          const SizedBox(height: 36),
          Container(
              height: 1,
              color: Colors.white24,
              margin: const EdgeInsets.symmetric(vertical: 10)),
          const Text(
            '© 2026 Laundry Surya Aneka',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _contactCard(IconData icon, String title, String value) {
    return Container(
      width: 230,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        border: Border.all(color: Colors.white24),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
                color: Colors.white, shape: BoxShape.circle),
            child: Icon(icon, color: kBlue, size: 26),
          ),
          const SizedBox(height: 14),
          Text(title,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white)),
          const SizedBox(height: 8),
          Text(value,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.white)),
        ],
      ),
    );
  }
}
