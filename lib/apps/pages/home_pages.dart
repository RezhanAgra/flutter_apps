import 'dart:async';

import 'package:flutter_apps/apps/models/flight_data.dart';
import 'package:flutter_apps/apps/models/places_models.dart';
import 'package:flutter_apps/apps/models/saved_destinations.dart';
import 'package:flutter_apps/apps/pages/detail_page.dart';
import 'package:flutter_apps/apps/themes/colors.dart';
import 'package:flutter_apps/apps/widgets/animated_widgets.dart';
import 'package:material_ui/material_ui.dart';

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  static const _bg = Color(0xFFF4F7F9);

  final _pageController = PageController(viewportFraction: .82);
  Timer? _autoPlay;
  String _query = '';
  String _category = categories.first;
  int _featuredPage = 0;

  List<Destination> get _featured {
    final sorted = [...destinations]..sort((a, b) => b.rating.compareTo(a.rating));
    return sorted.take(8).toList();
  }

  List<Destination> get _filtered {
    final q = _query.trim().toLowerCase();
    return destinations.where((d) {
      final matchCategory = _category == categories.first || d.category == _category;
      final matchQuery =
          q.isEmpty || d.name.toLowerCase().contains(q) || d.location.toLowerCase().contains(q);
      return matchCategory && matchQuery;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _autoPlay = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_pageController.hasClients) return;
      final next = (_featuredPage + 1) % _featured.length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _autoPlay?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    final showFeatured = _query.trim().isEmpty;

    return Scaffold(
      backgroundColor: _bg,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _Header(onChanged: (v) => setState(() => _query = v))),
          SliverToBoxAdapter(
            child: FadeSlideIn(
              delay: const Duration(milliseconds: 400),
              child: _CategoryChips(
                selected: _category,
                onSelected: (c) => setState(() => _category = c),
              ),
            ),
          ),
          if (showFeatured) ...[
            const SliverToBoxAdapter(child: _SectionTitle(title: 'Pilihan Terbaik')),
            SliverToBoxAdapter(child: _buildCarousel()),
          ],
          SliverToBoxAdapter(
            child: _SectionTitle(
              title: 'Jelajahi Destinasi',
              trailing: '${items.length} tempat',
            ),
          ),
          if (items.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(48),
                child: Column(
                  children: [
                    Icon(Icons.travel_explore, size: 56, color: kGrey),
                    const SizedBox(height: 12),
                    Text('Destinasi tidak ditemukan', style: TextStyle(color: kGrey)),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => FadeSlideIn(
                    // Key menyertakan filter agar animasi masuk berulang saat hasil berubah.
                    key: ValueKey('${items[index].id}-$_query-$_category'),
                    delay: Duration(milliseconds: 80 * index),
                    child: _ListCard(destination: items[index]),
                  ),
                  childCount: items.length,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCarousel() {
    final featured = _featured;
    return Column(
      children: [
        SizedBox(
          height: 340,
          child: PageView.builder(
            controller: _pageController,
            itemCount: featured.length,
            onPageChanged: (i) => setState(() => _featuredPage = i),
            itemBuilder: (context, index) => AnimatedBuilder(
              animation: _pageController,
              builder: (context, _) {
                // Selisih posisi halaman terhadap kartu ini, dipakai untuk skala dan parallax.
                var delta = (_featuredPage - index).toDouble();
                if (_pageController.position.haveDimensions) {
                  delta = (_pageController.page ?? _featuredPage.toDouble()) - index;
                }
                final scale = (1 - delta.abs() * .12).clamp(.85, 1.0);
                return Transform.scale(
                  scale: scale,
                  child: _FeaturedCard(
                    destination: featured[index],
                    parallax: delta.clamp(-1.0, 1.0),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < featured.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                height: 8,
                width: i == _featuredPage ? 24 : 8,
                decoration: BoxDecoration(
                  color: i == _featuredPage ? kPrimary : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const _Header({required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [kPrimary, const Color(0xFF2FA4C0)],
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(36)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeSlideIn(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.explore_rounded, color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 10),
                    const Text('Travia',
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: .5)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const FadeSlideIn(
                delay: Duration(milliseconds: 120),
                child: Text('Jelajah Keindahan\nIndonesia',
                    style: TextStyle(
                        fontSize: 32,
                        height: 1.15,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
              ),
              const SizedBox(height: 8),
              FadeSlideIn(
                delay: const Duration(milliseconds: 220),
                child: Text('Temukan keindahan untuk cerita berikutnya',
                    style: TextStyle(fontSize: 14, color: Colors.white.withValues(alpha: .85))),
              ),
              const SizedBox(height: 20),
              FadeSlideIn(
                delay: const Duration(milliseconds: 320),
                child: Material(
                  elevation: 6,
                  shadowColor: Colors.black26,
                  borderRadius: BorderRadius.circular(16),
                  child: TextField(
                    onChanged: onChanged,
                    decoration: InputDecoration(
                      hintText: 'Cari destinasi atau lokasi',
                      prefixIcon: Icon(Icons.search_rounded, color: kPrimary),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryChips extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelected;
  const _CategoryChips({required this.selected, required this.onSelected});

  static const _icons = {
    'Semua': Icons.apps_rounded,
    'Pantai': Icons.beach_access_rounded,
    'Budaya': Icons.temple_buddhist_rounded,
    'Alam': Icons.landscape_rounded,
  };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 76,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        itemCount: categories.length,
        separatorBuilder: (context, i) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final c = categories[i];
          final active = c == selected;
          return Pressable(
            onTap: () => onSelected(c),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: active ? kPrimary : Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: active ? .18 : .06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(_icons[c] ?? Icons.place, size: 18, color: active ? Colors.white : kPrimary),
                  const SizedBox(width: 6),
                  Text(c,
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: active ? Colors.white : Colors.black87)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String? trailing;
  const _SectionTitle({required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          if (trailing != null) Text(trailing!, style: TextStyle(color: kGrey)),
        ],
      ),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final Destination destination;
  final double parallax;
  const _FeaturedCard({required this.destination, required this.parallax});

  @override
  Widget build(BuildContext context) {
    final d = destination;
    final tag = 'featured-${d.id}';

    return Pressable(
      onTap: () => openDestination(context, d, tag),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .22),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Hero(
                tag: tag,
                child: DestinationImage(url: d.image, alignment: Alignment(parallax * .8, 0)),
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [.35, 1],
                    colors: [Colors.transparent, Colors.black87],
                  ),
                ),
              ),
              Positioned(
                top: 16,
                left: 16,
                child: _Glass(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded, size: 16, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(d.rating.toStringAsFixed(1),
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                    ],
                  ),
                ),
              ),
              Positioned(top: 8, right: 8, child: SaveButton(id: d.id, color: Colors.white)),
              Positioned(
                left: 22,
                right: 22,
                bottom: 22,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Glass(
                      child: Text(d.category,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                    ),
                    const SizedBox(height: 10),
                    Text(d.name,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.place_rounded, color: Colors.white70, size: 16),
                        const SizedBox(width: 4),
                        Text(d.location, style: const TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ListCard extends StatelessWidget {
  final Destination destination;
  const _ListCard({required this.destination});

  @override
  Widget build(BuildContext context) {
    final d = destination;
    final tag = 'list-${d.id}';

    return Pressable(
      onTap: () => openDestination(context, d, tag),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .07),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: SizedBox(
                width: 100,
                height: 100,
                child: Hero(tag: tag, child: DestinationImage(url: d.image)),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: kPrimary.withValues(alpha: .1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(d.category,
                        style: TextStyle(
                            fontSize: 11, fontWeight: FontWeight.w700, color: kPrimary)),
                  ),
                  const SizedBox(height: 6),
                  Text(d.name,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(Icons.place_rounded, size: 14, color: kGrey),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(d.location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: kGrey, fontSize: 13)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, size: 16, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(d.rating.toStringAsFixed(1),
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      const Spacer(),
                      Text(formatRupiah(d.price),
                          style: TextStyle(
                              fontWeight: FontWeight.w800, fontSize: 13, color: kPrimary)),
                    ],
                  ),
                ],
              ),
            ),
            SaveButton(id: d.id),
          ],
        ),
      ),
    );
  }
}

class _Glass extends StatelessWidget {
  final Widget child;
  const _Glass({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: .35),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white24),
      ),
      child: child,
    );
  }
}
