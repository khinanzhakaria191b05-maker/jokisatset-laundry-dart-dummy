import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF2563EB);
  static const primaryDark = Color(0xFF1D4ED8);
  static const bg = Color(0xFFF4F7FB);
  static const text = Color(0xFF111827);
  static const orange = Color(0xFFFFA500);
  static const green = Color(0xFF008000);
  static const red = Color(0xFFFF0000);
  static const gray = Color(0xFF6B7280);
}

Color statusColor(String status) {
  switch (status) {
    case 'Menunggu Penimbangan':
      return AppColors.gray;
    case 'Diproses':
      return AppColors.orange;
    case 'Dicuci':
      return AppColors.primary;
    case 'Selesai':
      return AppColors.green;
    case 'Belum Bayar':
      return AppColors.red;
    case 'Menunggu Verifikasi':
      return AppColors.orange;
    case 'Lunas':
      return AppColors.green;
    case 'Ya':
      return AppColors.green;
    case 'Tidak':
      return AppColors.orange;
    case 'Offline':
      return AppColors.green;
    case 'Online':
      return AppColors.primary;
    default:
      return AppColors.gray;
  }
}

String statusLabel(String status) {
  if (status == 'Menunggu Penimbangan') return 'Menunggu';
  if (status == 'Menunggu Verifikasi') return 'Verifikasi';
  return status;
}

class StatusBadge extends StatelessWidget {
  final String text;
  final Color? color;
  const StatusBadge({super.key, required this.text, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color ?? statusColor(text),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        statusLabel(text),
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

String formatRupiah(int value) {
  final s = value.toString();
  final buffer = StringBuffer();
  int count = 0;
  for (int i = s.length - 1; i >= 0; i--) {
    buffer.write(s[i]);
    count++;
    if (count % 3 == 0 && i != 0) buffer.write('.');
  }
  return 'Rp ${buffer.toString().split('').reversed.join('')}';
}
