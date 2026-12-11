class Destination {
  final String name;
  final String image;
  final double rating;

  const Destination({
    required this.name,
    required this.image,
    required this.rating,
  });
}
final List<Destination> destinations = const [
    Destination(
      name: 'Bali',
      image: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800',
      rating: 4.8,
    ),
    Destination(
      name: 'Yogyakarta',
      image: 'https://images.unsplash.com/photo-1584810359583-96fc3448beaa?w=800',
      rating: 4.7,
    ),
    Destination(
      name: 'Raja Ampat',
      image: 'https://images.unsplash.com/photo-1516690561799-46d8f74f9abf?w=800',
      rating: 4.9,
    ),
    Destination(
      name: 'Labuan Bajo',
      image: 'https://images.unsplash.com/photo-1571366343168-631c5bcca7a4?w=800',
      rating: 4.6,
    ),
    Destination(
      name: 'Danau Toba',
      image: 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?w=800',
      rating: 4.5,
    ),
  ];