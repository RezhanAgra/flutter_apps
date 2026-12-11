class Destination {
  final int id;
  final String name;
  final String location;
  final String image;
  final double rating;

  const Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.image,
    required this.rating,
  });
}
final List<Destination> destinations = const [
    Destination(
      id: 1,
      name: 'Bali',
      location: 'Bali',
      image: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800',
      rating: 4.8,
    ),
    Destination(
      id: 2,
      name: 'Yogyakarta',
      location: 'DI Yogyakarta',
      image: 'https://images.unsplash.com/photo-1584810359583-96fc3448beaa?w=800',
      rating: 4.7,
    ),
    Destination(
      id: 3,
      name: 'Raja Ampat',
      location: 'Papua Barat Daya',
      image: 'https://images.unsplash.com/photo-1516690561799-46d8f74f9abf?w=800',
      rating: 4.9,
    ),
    Destination(
      id: 4,
      name: 'Labuan Bajo',
      location: 'Nusa Tenggara Timur',
      image: 'https://images.unsplash.com/photo-1571366343168-631c5bcca7a4?w=800',
      rating: 4.6,
    ),
    Destination(
      id: 5,
      name: 'Danau Toba',
      location: 'Sumatera Utara',
      image: 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?w=800',
      rating: 4.5,
    ),
  ];