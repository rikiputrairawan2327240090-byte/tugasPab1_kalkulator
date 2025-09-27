
import 'dart:io';
import 'package:latihankalku/kalkulator.dart';

void main() {
  bool ulang = true;
  Kalkulator kalkulator = Kalkulator();

  while (ulang) {
    double? bil1;
    while (true) {
      stdout.write("Masukkan bilangan pertama: ");
      String? input1 = stdin.readLineSync();
      try {
        bil1 = double.parse(input1!);
        break;
      } catch (e) {
        print("Tidak valid!!! Masukkan angka !");
      }
    }

    double? bil2;
    while (true) {
      stdout.write("Masukkan bilangan kedua: ");
      String? input2 = stdin.readLineSync();
      try {
        bil2 = double.parse(input2!);
        break;
      } catch (e) {
        print("Tidak valid!!! Masukkan angka !");
      }
    }

    print("\nPilih operasi matematika:");
    print("[1] Tambah");
    print("[2] Kurang");
    print("[3] Kali");
    print("[4] Bagi");

    stdout.write("Masukkan pilihan (1-4): ");
    String? pilihan = stdin.readLineSync();

    try {
      double hasil;

      if (pilihan == "1") {
        hasil = kalkulator.tambah(bil1, bil2);
        print("Hasil : $hasil");
      } else if (pilihan == "2") {
        hasil = kalkulator.kurang(bil1, bil2);
        print("Hasil : $hasil");
      } else if (pilihan == "3") {
        hasil = kalkulator.kali(bil1, bil2);
        print("Hasil : $hasil");
      } else if (pilihan == "4") {
        hasil = kalkulator.bagi(bil1, bil2);
        print("Hasil: : $hasil");
      } else {
        print("Pilihan tidak valid.");
      }
    } catch (e) {
      print(e);
    }

    stdout.write("\nApakah ingin menghitung lagi? (Y/T): ");
    String? jawab = stdin.readLineSync();
    if (jawab == null || jawab.toUpperCase() != "Y") {
      ulang = false;
      print("Aplikasi selesai. Terima kasih!");
    }
  }
}

