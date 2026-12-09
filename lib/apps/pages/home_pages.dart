import 'package:flutter_apps/apps/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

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

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  static const String _fallbackImage = 'assets/images/Gunung.jpeg';

  final List<Destination> _destinations = const [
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

//Card
  Widget _buildDestinationCard(Destination d) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          SizedBox(
            height: 180,
            width: double.infinity,
            child: Image.network(
              d.image,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) => progress == null
                  ? child
                  : const Center(child: CircularProgressIndicator()),
              errorBuilder: (context, error, stack) =>
                  Image.asset(_fallbackImage, fit: BoxFit.cover),
            ),
          ),
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star_rounded, size: 16, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text(
                    d.rating.toStringAsFixed(1),
                    style: TextStyle(
                        color: kWhite,
                        fontWeight: FontWeight.w700,
                        fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(12),
              color: Colors.black54,
              child: Row(
                children: [
                  Icon(Icons.place_rounded, color: kWhite, size: 18),
                  const SizedBox(width: 6),
                  Text(
                    d.name,
                    style: TextStyle(
                        color: kWhite,
                        fontSize: 16,
                        fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: CustomScrollView(
                    slivers: [
                        SliverToBoxAdapter(
                            child: Padding(
                                padding: EdgeInsets.all(20),
                                child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                        Row(
                                            children: [
                                              Icon(Icons.explore_rounded, size: 26, color: kPrimary,), Padding(
                                              padding: const EdgeInsets.only(left:8.0),
                                              child: Text("Travia", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: kPrimary)),
                                              ),
                                            ],
                                        ),
                                        SizedBox(height: 20),
                                        Text("Jelajah Keindahan\nIndonesia", style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
                                        SizedBox(height: 8),
                                        Text("Temukan Keindahan Untuk Cerita Berikutnya", style: TextStyle(fontSize: 14, color: kGrey)),
                                        SizedBox(height: 12),
                                        TextField(
                                            decoration: InputDecoration(
                                                hintText: 'Cari Destinasi',
                                                prefixIcon: Icon(Icons.search_rounded),
                                                filled: true,
                                                fillColor: kWhite,
                                                contentPadding: EdgeInsets.symmetric(vertical: 12),
                                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)
                                            ),
                                        ),
                                        SizedBox(height: 20),
                                        Text("Destinasi Popular", style: TextStyle(fontSize: 18, color: KBlack54, fontWeight: FontWeight.w700)),
                                        SizedBox(height: 12),
                                    ],
                                ),
                                ),
                        ),
                        SliverPadding(
                            padding: EdgeInsets.all(20),
                            sliver: SliverList(
                                delegate: SliverChildBuilderDelegate(
                                    (context, index) => _buildDestinationCard(_destinations[index]),
                                    childCount: _destinations.length,
                                ),
                            ),
                        )
                    ],
                )
            ),
        bottomNavigationBar: NavigationBar(
          destinations: const [
            NavigationDestination(icon: Icon(Icons.explore_outlined), label: 'Jelajah'),
            NavigationDestination(icon: Icon(Icons.favorite_outline_outlined), label: 'Tersimpan'),
            NavigationDestination(icon: Icon(Icons.account_circle_outlined), label: 'Profil'),
          ],
          onDestinationSelected: (index) {
            if(index != 0){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Halaman Akan Segera Hadir")));
            }
          },
        ),
    );
  }
}