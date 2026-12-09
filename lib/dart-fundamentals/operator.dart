// ignore_for_file: avoid_print

void main() {
  operatorLogika(true, false);
}

void operatorLogika(bool a, bool b) {
 //operasi aritmatika
 /*int hasilTambah = a + b;
 int hasilKurang = a - b;
 int hasilKali = a * b;
 double hasilBagi = a / b;
 int Modulus = b % a;
 
 print("Hasil Penambahan = $hasilTambah $hasilKurang $hasilKali $hasilBagi $Modulus");
*/

//operasi perbandingan
/* bool samaDengan = a == b;
 bool tidakSamaDengan = a != b;
 bool lebihBesar = a > b;
 bool lebihKecil = a < b;
 bool lebihBesarSamaDengan = a >= b;
 bool lebihKecilSamaDengan = a <= b;
 print("Hasil Perbandingan = $samaDengan $tidakSamaDengan $lebihBesar $lebihKecil $lebihBesarSamaDengan $lebihKecilSamaDengan");
 */

//Operator logika
 bool logikaAND = a && b; // keduanya harus bernilai true agar hasilnya true
 bool logikaOR = a || b; // salah satu bernilai true maka hasilnya true
 bool logikaNOT = !a; //pembalikan

 print("$logikaAND, $logikaOR, $logikaNOT");
}