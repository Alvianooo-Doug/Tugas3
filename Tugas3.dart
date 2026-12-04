import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print('\n=== TUGAS 2 ===');
    print('1. Nilai Huruf');
    print('2. FizzBuzz');
    print('3. Hitung 5 Angka');
    print('4. Tebak Angka');
    print('0. Keluar');
    stdout.write('Pilih program: ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        nilaiHuruf();
        break;
      case '2':
        fizzBuzz();
        break;
      case '3':
        hitungAngka();
        break;
      case '4':
        tebakAngka();
        break;
      case '0':
        print('Sampai jumpa!');
        return;
      default:
        print('Pilihan tidak valid.');
    }
  }
}

// 1. Nilai huruf
void nilaiHuruf() {
  stdout.write('Masukkan nilai (0-100): ');
  int? nilai = int.tryParse(stdin.readLineSync() ?? '');

  if (nilai == null || nilai < 0 || nilai > 100) {
    print('Nilai harus berupa angka 0-100.');
    return;
  }

  String huruf;
  if (nilai >= 85) {
    huruf = 'A';
  } else if (nilai >= 70) {
    huruf = 'B';
  } else if (nilai >= 55) {
    huruf = 'C';
  } else {
    huruf = 'D';
  }
  print('Nilai huruf: $huruf');
}

// 2. FizzBuzz 1-20
void fizzBuzz() {
  for (int i = 1; i <= 20; i++) {
    if (i % 3 == 0 && i % 5 == 0) {
      print('FizzBuzz');
    } else if (i % 3 == 0) {
      print('Fizz');
    } else if (i % 5 == 0) {
      print('Buzz');
    } else {
      print(i);
    }
  }
}

// 3. Hitung 5 angka
void hitungAngka() {
  List<double> angka = [];

  for (int i = 1; i <= 5; i++) {
    double? n;
    while (n == null) {
      stdout.write('Masukkan angka ke-$i: ');
      n = double.tryParse(stdin.readLineSync() ?? '');
      if (n == null) print('Input tidak valid, coba lagi.');
    }
    angka.add(n);
  }

  double jumlah = 0;
  double maks = angka[0];
  double min = angka[0];

  for (double n in angka) {
    jumlah += n;
    if (n > maks) maks = n;
    if (n < min) min = n;
  }

  print('Jumlah    : $jumlah');
  print('Rata-rata : ${jumlah / angka.length}');
  print('Maksimum  : $maks');
  print('Minimum   : $min');
}

// 4. Tebak angka 0-5
void tebakAngka() {
  var random = Random();
  int angkaRandom = random.nextInt(6); // 0 sampai 5
  int? tebakan;

  while (tebakan != angkaRandom) {
    stdout.write('Tebak angka (0-5): ');
    tebakan = int.tryParse(stdin.readLineSync() ?? '');

    if (tebakan == null || tebakan < 0 || tebakan > 5) {
      print('Masukkan angka antara 0 sampai 5.');
      tebakan = null;
    } else if (tebakan == angkaRandom) {
      print('Selamat, tebakan Anda benar!');
    } else {
      print('Salah, coba lagi.');
    }
  }
}