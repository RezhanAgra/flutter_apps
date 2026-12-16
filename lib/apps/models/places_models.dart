class Destination {
  final int id;
  final String name;
  final String location;
  final String image;
  final double rating;
  final String description;

  const Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.image,
    required this.rating,
    required this.description,
  });
}
final List<Destination> destinations = const [
    Destination(
      id: 1,
      name: 'Bali',
      location: 'Bali',
      image: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800',
      rating: 4.8,
      description: 'Pulau Dewata dengan pantai, pura, dan budaya yang memikat.',
    ),
    Destination(
      id: 2,
      name: 'Yogyakarta',
      location: 'DI Yogyakarta',
      image: 'https://images.unsplash.com/photo-1584810359583-96fc3448beaa?w=800',
      rating: 4.7,
      description: 'Kota budaya dengan keraton, candi, dan kuliner khas.',
    ),
    Destination(
      id: 3,
      name: 'Raja Ampat',
      location: 'Papua Barat Daya',
      image: 'https://images.unsplash.com/photo-1516690561799-46d8f74f9abf?w=800',
      rating: 4.9,
      description: 'Gugusan pulau karst dengan keindahan bawah laut yang luar biasa.',
    ),
    Destination(
      id: 4,
      name: 'Labuan Bajo',
      location: 'Nusa Tenggara Timur',
      image: 'https://images.unsplash.com/photo-1571366343168-631c5bcca7a4?w=800',
      rating: 4.6,
      description: 'Gerbang menuju Taman Nasional Komodo dengan panorama laut yang indah.',
    ),
    Destination(
      id: 5,
      name: 'Danau Toba',
      location: 'Sumatera Utara',
      image: 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?w=800',
      rating: 4.5,
      description: 'Danau vulkanik luas dengan Pulau Samosir di tengahnya.',
    ),
  ];