import 'dart:io';
import 'dart:async';

void main() async {
  // ===== 1. Data Diri =====
  print('=== DATA DIRI ===');
  stdout.write('Nama: ');
  String? nama = stdin.readLineSync();
  stdout.write('NIM: ');
  String? nim = stdin.readLineSync();
  stdout.write('Program Studi: ');
  String? prodi = stdin.readLineSync();

  print('\nHalo, ${nama ?? '-'} dari ${prodi ?? '-'}!');
  print('=============================\n');

  // ===== 2. List Mata Kuliah =====
  List<String> mataKuliah = [
    "Bahasa Indonesia",
    "Pengembangan Diri",
    "Keamanan Informasi",
    "Keamanan Jaringan",
    "Pemrograman Mobile 2",
    "Pemrograman Web 1",
    "Sistem Informasi Enterprise",
    "Sistem Mikroprosesor",
  ];

  // ===== 3. Input Harapan Nilai untuk Setiap Matkul =====
  Map<String, String> harapanNilai = {};
  for (var matkul in mataKuliah) {
    stdout.write('Masukkan harapan nilai untuk $matkul: ');
    String? nilai = stdin.readLineSync();
    harapanNilai[matkul] = nilai ?? '-';
  }

  // ===== 4. Tampilkan Semua Data =====
  print('\n=== RINGKASAN DATA ===');
  print('Nama : ${nama ?? '-'}');
  print('NIM : ${nim ?? '-'}');
  print('Prodi : ${prodi ?? '-'}\n');
  print('Daftar Harapan Nilai:');
  harapanNilai.forEach((matkul, nilai) {
    print('- $matkul: $nilai');
  });

  // ===== 5. Asynchronous Function untuk Motivasi =====
  await tampilkanMotivasi();
}

Future<void> tampilkanMotivasi() async {
  await Future.delayed(Duration(seconds: 2)); // simulasi delay async
  print('Kesuksesan dimulai dari langkah, bukan angan yang mewah');
  print('Jangan pernah menyerah karena lelah, karena impian butuh darah');
}
