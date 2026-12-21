class Highlight {
  final String name;
  final String description;

  const Highlight(this.name, this.description);
}

class Destination {
  final int id;
  final String name;
  final String location;
  final String image;
  final double rating;
  final String description;
  final String category;

  /// Estimasi paket wisata per orang (rupiah), bukan harga resmi.
  final int price;

  /// Kode dan nama kota bandara tujuan.
  final String airportCode;
  final String airportCity;

  /// Penjelasan lengkap, satu elemen per paragraf.
  final List<String> about;
  final String bestTime;
  final String access;
  final List<Highlight> highlights;
  final List<String> activities;
  final List<String> tips;

  /// Keterangan hak cipta foto bila diperlukan (mis. lisensi CC).
  final String imageCredit;

  const Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.image,
    required this.rating,
    required this.description,
    required this.category,
    required this.price,
    required this.airportCode,
    required this.airportCity,
    this.about = const [],
    this.bestTime = '-',
    this.access = '',
    this.highlights = const [],
    this.activities = const [],
    this.tips = const [],
    this.imageCredit = '',
  });
}

const List<String> categories = ['Semua', 'Pantai', 'Budaya', 'Alam'];

const List<Destination> destinations = [
  Destination(
    id: 1,
    name: 'Bali',
    location: 'Bali',
    image: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800',
    rating: 4.8,
    description: 'Pulau Dewata dengan pantai, pura, dan budaya yang memikat.',
    category: 'Pantai',
    price: 2500000,
    airportCode: 'DPS',
    airportCity: 'Denpasar',
    about: [
      'Bali dikenal sebagai Pulau Dewata, tempat alam, seni, dan tradisi Hindu berpadu dalam keseharian masyarakatnya. Upacara, tarian, dan sesaji hadir hampir di setiap sudut pulau.',
      'Dari pantai berpasir untuk berselancar dan menikmati matahari terbenam, sawah terasering yang hijau, hingga pura di tebing karang, Bali cocok untuk liburan santai maupun petualangan.',
    ],
    bestTime: 'Apr – Okt',
    access: 'Bandara Internasional I Gusti Ngurah Rai (DPS), Denpasar',
    highlights: [
      Highlight('Pura Uluwatu', 'Pura di atas tebing karang dengan pemandangan laut lepas.'),
      Highlight('Tegallalang', 'Sawah terasering ikonik di sekitar Ubud.'),
      Highlight('Tanah Lot', 'Pura di atas batu karang yang terkenal dengan senjanya.'),
      Highlight('Ubud', 'Pusat seni, galeri, dan pertunjukan tari tradisional.'),
    ],
    activities: ['Berselancar', 'Tari Kecak', 'Yoga & spa', 'Snorkeling', 'Menikmati sunset'],
    tips: [
      'Kenakan pakaian sopan dan kain saat memasuki pura.',
      'Musim hujan sekitar November–Maret; kunjungi April–Oktober untuk cuaca lebih cerah.',
      'Sewa motor atau mobil dengan sopir untuk menjangkau banyak lokasi.',
    ],
  ),
  Destination(
    id: 2,
    name: 'Yogyakarta',
    location: 'DI Yogyakarta',
    image: 'https://images.unsplash.com/photo-1584810359583-96fc3448beaa?w=800',
    rating: 4.7,
    description: 'Kota budaya dengan keraton, candi, dan kuliner khas.',
    category: 'Budaya',
    price: 1800000,
    airportCode: 'YIA',
    airportCity: 'Yogyakarta',
    about: [
      'Yogyakarta adalah pusat budaya Jawa yang masih hidup. Keraton tetap menjadi pusat tradisi, sementara seni batik, gamelan, dan wayang terus dilestarikan.',
      'Kota ini juga dekat dengan candi-candi bersejarah dan punya suasana yang ramah bagi pejalan kaki, pelajar, dan pencinta kuliner.',
    ],
    bestTime: 'Mei – Sep',
    access: 'Bandara Internasional Yogyakarta (YIA), Kulon Progo',
    highlights: [
      Highlight('Candi Prambanan', 'Kompleks candi Hindu megah dengan relief Ramayana.'),
      Highlight('Keraton Yogyakarta', 'Istana sultan dengan museum dan pertunjukan budaya.'),
      Highlight('Jalan Malioboro', 'Pusat belanja, kuliner, dan oleh-oleh khas Yogyakarta.'),
      Highlight('Taman Sari', 'Bekas taman istana dengan kolam dan lorong bawah tanah.'),
    ],
    activities: ['Wisata candi', 'Belanja batik', 'Wisata kuliner', 'Naik andong', 'Belajar membatik'],
    tips: [
      'Kunjungi candi di pagi hari agar tidak terlalu panas dan ramai.',
      'Pakai alas kaki yang nyaman, banyak lokasi yang perlu berjalan kaki.',
      'Cicipi gudeg, bakpia, dan kopi joss khas angkringan.',
    ],
  ),
  Destination(
    id: 3,
    name: 'Raja Ampat',
    location: 'Papua Barat Daya',
    image: 'https://images.unsplash.com/photo-1516690561799-46d8f74f9abf?w=800',
    rating: 4.9,
    description: 'Gugusan pulau karst dengan keindahan bawah laut yang luar biasa.',
    category: 'Pantai',
    price: 6500000,
    airportCode: 'DEO',
    airportCity: 'Sorong',
    about: [
      'Raja Ampat adalah gugusan ratusan pulau karst di ujung barat Papua. Perairannya termasuk yang paling kaya keanekaragaman hayati laut di dunia.',
      'Selain surga bagi penyelam dan pengamat burung, kampung-kampung di sini menawarkan homestay sederhana dan keramahan masyarakat lokal.',
    ],
    bestTime: 'Okt – Apr',
    access: 'Bandara Domine Eduard Osok (DEO), Sorong, lalu kapal ke Waisai',
    highlights: [
      Highlight('Piaynemo', 'Gugusan pulau karst yang terlihat dari bukit pandang.'),
      Highlight('Wayag', 'Pulau-pulau karst dengan laguna biru yang ikonik.'),
      Highlight('Pulau Arborek', 'Kampung wisata dengan terumbu karang dangkal untuk snorkeling.'),
      Highlight('Misool', 'Perairan jernih dengan lanskap pulau dan gua laut.'),
    ],
    activities: ['Menyelam', 'Snorkeling', 'Island hopping', 'Mengamati burung', 'Berkayak'],
    tips: [
      'Siapkan tiket masuk kawasan konservasi dan bawa uang tunai secukupnya.',
      'Gunakan tabir surya yang ramah terumbu karang.',
      'Pesan homestay dan transportasi kapal jauh-jauh hari.',
    ],
  ),
  Destination(
    id: 4,
    name: 'Labuan Bajo',
    location: 'Nusa Tenggara Timur',
    image: 'https://images.unsplash.com/photo-1571366343168-631c5bcca7a4?w=800',
    rating: 4.6,
    description: 'Gerbang menuju Taman Nasional Komodo dengan panorama laut yang indah.',
    category: 'Pantai',
    price: 4500000,
    airportCode: 'LBJ',
    airportCity: 'Labuan Bajo',
    about: [
      'Labuan Bajo adalah kota pelabuhan di ujung barat Pulau Flores dan pintu masuk utama ke Taman Nasional Komodo.',
      'Dari sini Anda dapat berlayar menjelajahi pulau-pulau berbukit savana, bertemu komodo di habitat aslinya, dan menyelam di perairan yang kaya biota laut.',
    ],
    bestTime: 'Mei – Sep',
    access: 'Bandara Komodo (LBJ), Labuan Bajo',
    highlights: [
      Highlight('Pulau Padar', 'Bukit dengan pemandangan tiga teluk berpasir berbeda warna.'),
      Highlight('Pulau Komodo', 'Habitat asli komodo di dalam taman nasional.'),
      Highlight('Pantai Pink', 'Pantai berpasir kemerahan dengan air jernih untuk snorkeling.'),
      Highlight('Manta Point', 'Lokasi berenang bersama pari manta.'),
    ],
    activities: ['Berlayar dengan kapal phinisi', 'Trekking Pulau Padar', 'Melihat komodo', 'Menyelam', 'Menikmati sunset'],
    tips: [
      'Ikuti arahan ranger saat melihat komodo dan jaga jarak aman.',
      'Trekking di pagi atau sore hari; bawa topi dan air minum.',
      'Pilih paket kapal sesuai lama perjalanan dan jumlah pulau yang ingin dikunjungi.',
    ],
  ),
  Destination(
    id: 5,
    name: 'Danau Toba',
    location: 'Sumatera Utara',
    image: 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?w=800',
    rating: 4.5,
    description: 'Danau vulkanik luas dengan Pulau Samosir di tengahnya.',
    category: 'Alam',
    price: 2200000,
    airportCode: 'DTB',
    airportCity: 'Silangit',
    about: [
      'Danau Toba terbentuk dari letusan gunung api purba dan kini menjadi danau vulkanik terbesar di Indonesia, dengan Pulau Samosir di tengahnya.',
      'Udaranya sejuk dan budayanya kental. Di sekitar danau Anda bisa mengenal rumah adat, ukiran, dan musik tradisional suku Batak.',
    ],
    bestTime: 'Jun – Sep',
    access: 'Bandara Silangit (DTB) atau Kualanamu (KNO), Medan, lalu perjalanan darat',
    highlights: [
      Highlight('Pulau Samosir', 'Pulau di tengah danau dengan desa dan budaya Batak.'),
      Highlight('Tuktuk', 'Kawasan penginapan tepi danau yang santai.'),
      Highlight('Batu Kursi Siallagan', 'Situs batu sidang adat di Desa Ambarita.'),
      Highlight('Bukit Holbung', 'Perbukitan hijau dengan pemandangan danau.'),
    ],
    activities: ['Menyeberang ke Samosir', 'Mengenal budaya Batak', 'Bersepeda keliling pulau', 'Berenang', 'Wisata kuliner'],
    tips: [
      'Bawa jaket, udara di sekitar danau cukup sejuk terutama malam hari.',
      'Sewa motor atau sepeda di Tuktuk untuk berkeliling Samosir.',
      'Cicipi arsik dan kopi khas Sumatera Utara.',
    ],
  ),
  Destination(
    id: 6,
    name: 'Candi Borobudur',
    location: 'Jawa Tengah',
    image:
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8e/Borobudur%2C_Java%2C_Indonesia%2C_20220817_1013_8739.jpg/960px-Borobudur%2C_Java%2C_Indonesia%2C_20220817_1013_8739.jpg',
    imageCredit: 'Foto: Jakub Hałun / Wikimedia Commons (CC BY-SA 4.0)',
    rating: 4.8,
    description: 'Candi Buddha terbesar di dunia dengan ribuan relief dan stupa.',
    category: 'Budaya',
    price: 1700000,
    airportCode: 'YIA',
    airportCity: 'Yogyakarta',
    about: [
      'Borobudur adalah candi Buddha dari abad ke-8 di Magelang, Jawa Tengah, dan termasuk Warisan Dunia UNESCO. Bangunannya berundak dengan stupa di puncak dan ribuan panel relief di dindingnya.',
      'Banyak pengunjung datang saat pagi untuk menikmati suasana tenang dan kabut tipis di sekitar candi, lalu melanjutkan ke desa-desa dan candi kecil di sekitarnya.',
    ],
    bestTime: 'Mei – Sep',
    access: 'Bandara Internasional Yogyakarta (YIA), lalu perjalanan darat sekitar 1–2 jam',
    highlights: [
      Highlight('Stupa Induk', 'Stupa terbesar di puncak candi dengan pemandangan sekitar.'),
      Highlight('Relief Candi', 'Panel relief yang menggambarkan ajaran dan kehidupan masa lalu.'),
      Highlight('Candi Mendut', 'Candi Buddha yang berada tidak jauh dari Borobudur.'),
      Highlight('Desa Wisata Sekitar', 'Kampung dengan kerajinan dan kuliner khas Magelang.'),
    ],
    activities: ['Wisata sejarah', 'Menikmati sunrise', 'Bersepeda desa', 'Belajar kerajinan', 'Fotografi'],
    tips: [
      'Datang pagi agar lebih sejuk dan tidak terlalu ramai.',
      'Ikuti aturan kunjungan kawasan cagar budaya, termasuk alas kaki khusus saat naik candi.',
      'Cek ketentuan tiket dan kuota kunjungan terbaru sebelum berangkat.',
    ],
  ),
];
