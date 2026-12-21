import 'package:flutter_apps/apps/models/places_models.dart';

/// Bandara asal yang bisa dipilih.
const List<({String code, String city})> origins = [
  (code: 'CGK', city: 'Jakarta'),
  (code: 'BDO', city: 'Bandung'),
  (code: 'SUB', city: 'Surabaya'),
  (code: 'KNO', city: 'Medan'),
  (code: 'UPG', city: 'Makassar'),
];

/// Estimasi tarif sekali jalan per orang (rupiah): kode asal -> id destinasi -> tarif.
/// Angka simulasi untuk demo, bukan tarif maskapai sebenarnya.
const Map<String, Map<int, int>> _baseFares = {
  'CGK': {1: 1300000, 2: 900000, 3: 3500000, 4: 2000000, 5: 1500000, 6: 900000},
  'BDO': {1: 1450000, 2: 850000, 3: 3700000, 4: 2150000, 5: 1650000, 6: 850000},
  'SUB': {1: 1000000, 2: 800000, 3: 3200000, 4: 1700000, 5: 1900000, 6: 800000},
  'KNO': {1: 2100000, 2: 1700000, 3: 4200000, 4: 2800000, 5: 600000, 6: 1700000},
  'UPG': {1: 1500000, 2: 1500000, 3: 2300000, 4: 1800000, 5: 2700000, 6: 1500000},
};

/// Wilayah tujuan untuk destinasi yang belum punya tarif khusus per kota asal.
const Map<int, String> _destRegion = {
  7: 'jawa',
  8: 'jawa',
  9: 'sulawesi',
  10: 'jawa',
  11: 'kalimantan',
  12: 'balinusra',
  13: 'malukupapua',
  14: 'jawa',
  15: 'kalimantan',
  16: 'balinusra',
  17: 'balinusra',
  18: 'sulawesi',
  19: 'jawa',
  20: 'balinusra',
  21: 'malukupapua',
  22: 'sumatera',
  23: 'jawa',
  24: 'sumatera',
  25: 'sulawesi',
};

/// Wilayah kota asal.
const Map<String, String> _originRegion = {
  'CGK': 'jawa',
  'BDO': 'jawa',
  'SUB': 'jawa',
  'KNO': 'sumatera',
  'UPG': 'sulawesi',
};

/// Estimasi tarif per orang menurut wilayah asal -> wilayah tujuan.
const Map<String, Map<String, int>> _regionFares = {
  'jawa': {'jawa': 800000, 'sumatera': 1500000, 'balinusra': 1300000, 'kalimantan': 1600000, 'sulawesi': 2000000, 'malukupapua': 3000000},
  'sumatera': {'jawa': 1400000, 'sumatera': 800000, 'balinusra': 2100000, 'kalimantan': 2300000, 'sulawesi': 3000000, 'malukupapua': 4000000},
  'sulawesi': {'jawa': 1500000, 'sumatera': 2800000, 'balinusra': 1500000, 'kalimantan': 1800000, 'sulawesi': 1200000, 'malukupapua': 2300000},
};

class FlightSlot {
  final String label;
  final String time;
  final double factor;
  const FlightSlot(this.label, this.time, this.factor);
}

const List<FlightSlot> flightSlots = [
  FlightSlot('Pagi', '06:10', 1.0),
  FlightSlot('Siang', '11:45', 1.08),
  FlightSlot('Sore', '17:30', 1.15),
];

const double businessFactor = 2.2;

/// Tarif per orang, dibulatkan ke ribuan.
int fareFor({
  required String originCode,
  required Destination destination,
  required FlightSlot slot,
  required bool business,
}) {
  final base = _baseFares[originCode]?[destination.id] ??
      _regionFares[_originRegion[originCode]]?[_destRegion[destination.id]] ??
      1500000;
  final raw = base * slot.factor * (business ? businessFactor : 1);
  return (raw / 1000).round() * 1000;
}

String formatRupiah(int value) {
  final digits = value.toString();
  final buf = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buf.write('.');
    buf.write(digits[i]);
  }
  return 'Rp $buf';
}

const _months = [
  'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
  'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
];
const _days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];

String formatDate(DateTime d) =>
    '${_days[d.weekday - 1]}, ${d.day} ${_months[d.month - 1]} ${d.year}';
