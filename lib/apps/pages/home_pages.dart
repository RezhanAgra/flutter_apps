import 'package:flutter_apps/apps/models/places_models.dart';
import 'package:flutter_apps/apps/models/saved_destinations.dart';
import 'package:flutter_apps/apps/pages/detail_page.dart';
import 'package:flutter_apps/apps/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  static const String _fallbackImage = 'assets/images/Gunung.jpeg';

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
                            padding: EdgeInsets.fromLTRB(20, 0, 20, 20),
                            sliver: SliverList(
                                delegate: SliverChildBuilderDelegate(
                                    (context, index) => InkWell(
                                      onTap: (){
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPages(
                                          id: destinations[index].id,
                                          name: destinations[index].name,
                                          location: destinations[index].location,
                                          rating: destinations[index].rating.toStringAsFixed(1),
                                          images: destinations[index].image,
                                          deskripsi: destinations[index].description,
                                        )));
                                      },
                                      child: Card(
                                          margin: const EdgeInsets.only(bottom: 12),
                                          clipBehavior: Clip.antiAlias,
                                          child: Stack(
                                            children: [
                                              SizedBox(
                                                height: 180,
                                                width: double.infinity,
                                                child: Image.network(
                                                  destinations[index].image,
                                                  fit: BoxFit.cover,
                                                  loadingBuilder: (context, child, progress) => progress == null
                                                      ? child
                                                      : const Center(child: CircularProgressIndicator()),
                                                  errorBuilder: (context, error, stack) =>
                                                      Image.asset(_fallbackImage, fit: BoxFit.cover),
                                                ),
                                              ),
                                              const Positioned.fill(
                                                child: DecoratedBox(
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      begin: Alignment.topCenter,
                                                      end: Alignment.bottomCenter,
                                                      stops: [0.35, 1],
                                                      colors: [Colors.transparent, Colors.black54],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Positioned(
                                                top: 4,
                                                left: 4,
                                                child: SaveButton(id: destinations[index].id, color: kWhite),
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
                                                        destinations[index].rating.toStringAsFixed(1),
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
                                                        destinations[index].name,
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
                                        ),
                                    ),
                                    childCount: destinations.length,
                                ),
                            ),
                        )
                    ],
                )
            ),
    );
  }
}