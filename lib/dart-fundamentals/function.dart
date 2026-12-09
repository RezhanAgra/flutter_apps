// ignore_for_file: avoid_print

void main() {
  fungsi1();
  print(fungsi2(5, 10));

  const String nama = "My App";
  final int umur = 30;
  print("$nama, $umur");

  String? nullSafety;
  print(nullSafety); //null
}

//fungsi tanpa parameter
void fungsi1() {
  print("Hello, ini adalah fungsi ");
}

//fungsi dengan parameter
int fungsi2(int parameter1, int parameter2) {
  return parameter1 + parameter2;
}
