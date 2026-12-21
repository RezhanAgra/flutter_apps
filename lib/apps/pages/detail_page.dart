import 'package:flutter_apps/apps/models/flight_data.dart';
import 'package:flutter_apps/apps/models/places_models.dart';
import 'package:flutter_apps/apps/pages/flight_booking_page.dart';
import 'package:flutter_apps/apps/models/saved_destinations.dart';
import 'package:flutter_apps/apps/themes/colors.dart';
import 'package:flutter_apps/apps/widgets/animated_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Membuka halaman detail dengan transisi fade; [heroTag] harus sama dengan tag gambar sumber.
void openDestination(BuildContext context, Destination d, String heroTag) {
  Navigator.push(
    context,
    PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 500),
      reverseTransitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, animation, secondary) =>
          DetailPages(destination: d, heroTag: heroTag),
      transitionsBuilder: (context, animation, secondary, child) =>
          FadeTransition(opacity: animation, child: child),
    ),
  );
}

class DetailPages extends StatefulWidget {
  final Destination destination;
  final String? heroTag;
  const DetailPages({super.key, required this.destination, this.heroTag});

  @override
  State<DetailPages> createState() => _DetailPagesState();
}

class _DetailPagesState extends State<DetailPages> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final d = widget.destination;
    // Penundaan animasi bertambah untuk setiap bagian yang tampil.
    var step = 0;
    Duration next() => Duration(milliseconds: 150 + 90 * step++);

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 400,
            backgroundColor: kPrimary,
            foregroundColor: Colors.white,
            leading: const Padding(padding: EdgeInsets.all(8), child: _CircleBack()),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: CircleAvatar(
                  backgroundColor: Colors.black38,
                  child: SaveButton(id: d.id, color: Colors.white),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: widget.heroTag ?? 'dest-${d.id}',
                    child: DestinationImage(url: d.image),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0, .35, 1],
                        colors: [Colors.black45, Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Sudut atas konten membulat yang menumpuk di atas gambar.
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(28),
              child: Container(
                height: 28,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeSlideIn(
                    delay: next(),
                    child: Text(d.name,
                        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
                  ),
                  const SizedBox(height: 6),
                  FadeSlideIn(
                    delay: next(),
                    child: Row(
                      children: [
                        Icon(Icons.place_rounded, size: 18, color: kPrimary),
                        const SizedBox(width: 4),
                        Text(d.location,
                            style: TextStyle(fontSize: 15, color: Colors.grey.shade600)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  FadeSlideIn(
                    delay: next(),
                    child: Row(
                      children: [
                        Expanded(
                          child: _StatTile(
                            icon: Icons.star_rounded,
                            value: d.rating.toStringAsFixed(1),
                            label: 'Rating',
                            color: Colors.amber.shade700,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatTile(
                            icon: Icons.category_rounded,
                            value: d.category,
                            label: 'Kategori',
                            color: kPrimary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatTile(
                            icon: Icons.wb_sunny_rounded,
                            value: d.bestTime,
                            label: 'Waktu Terbaik',
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _section(next(), 'Tentang Destinasi', _buildAbout(d)),
                  if (d.highlights.isNotEmpty)
                    _section(next(), 'Tempat Menarik', _buildHighlights(d)),
                  if (d.activities.isNotEmpty)
                    _section(next(), 'Aktivitas Seru', _buildActivities(d)),
                  if (d.access.isNotEmpty)
                    _section(next(), 'Akses Menuju Lokasi', _buildAccess(d)),
                  if (d.tips.isNotEmpty) _section(next(), 'Tips Berkunjung', _buildTips(d)),
                  if (d.imageCredit.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Text(d.imageCredit, style: TextStyle(fontSize: 11, color: kGrey)),
                  ],
                  const SizedBox(height: 32),
                  FadeSlideIn(delay: next(), child: _buildPriceCard(d)),
                  const SizedBox(height: 12),
                  FadeSlideIn(delay: next(), child: _SaveBar(id: d.id)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceCard(Destination d) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [kPrimary, const Color(0xFF2FA4C0)]),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Estimasi paket wisata mulai dari',
              style: TextStyle(color: Colors.white.withValues(alpha: .85))),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(formatRupiah(d.price),
                  style: const TextStyle(
                      color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text('/ orang',
                    style: TextStyle(color: Colors.white.withValues(alpha: .85))),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: FilledButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FlightBookingPage(destination: d)),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: kPrimary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              icon: const Icon(Icons.flight_takeoff_rounded),
              label: Text('Pesan Tiket Pesawat ke ${d.airportCode}',
                  style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(Duration delay, String title, Widget child) {
    return FadeSlideIn(
      delay: delay,
      child: Padding(
        padding: const EdgeInsets.only(top: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildAbout(Destination d) {
    final paragraphs = d.about.isEmpty ? [d.description] : d.about;
    final canExpand = paragraphs.length > 1;
    final shown = _expanded || !canExpand ? paragraphs : [paragraphs.first];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final p in shown)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(p,
                      style: TextStyle(fontSize: 15, height: 1.6, color: Colors.grey.shade700)),
                ),
            ],
          ),
        ),
        if (canExpand)
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Text(_expanded ? 'Tampilkan lebih sedikit' : 'Selengkapnya',
                style: TextStyle(color: kPrimary, fontWeight: FontWeight.w700)),
          ),
      ],
    );
  }

  Widget _buildHighlights(Destination d) {
    return Column(
      children: [
        for (var i = 0; i < d.highlights.length; i++)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F7F9),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: kPrimary,
                  child: Text('${i + 1}',
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(d.highlights[i].name,
                          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                      const SizedBox(height: 2),
                      Text(d.highlights[i].description,
                          style: TextStyle(color: Colors.grey.shade700, height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildActivities(Destination d) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final a in d.activities)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: kPrimary.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(a,
                style: TextStyle(color: kPrimary, fontWeight: FontWeight.w700, fontSize: 13)),
          ),
      ],
    );
  }

  Widget _buildAccess(Destination d) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.flight_land_rounded, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Text(d.access, style: const TextStyle(fontWeight: FontWeight.w600, height: 1.4)),
          ),
        ],
      ),
    );
  }

  Widget _buildTips(Destination d) {
    return Column(
      children: [
        for (final t in d.tips)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lightbulb_rounded, size: 20, color: Colors.amber.shade700),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(t, style: TextStyle(color: Colors.grey.shade700, height: 1.4)),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _CircleBack extends StatelessWidget {
  const _CircleBack();

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.black38,
      child: IconButton(
        tooltip: 'Kembali',
        icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
        onPressed: () => Navigator.maybePop(context),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;
  const _StatTile({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 6),
          Text(value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
        ],
      ),
    );
  }
}

class _SaveBar extends StatelessWidget {
  final int id;
  const _SaveBar({required this.id});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Set<int>>(
      valueListenable: savedIds,
      builder: (context, ids, _) {
        final saved = ids.contains(id);
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          height: 56,
          decoration: BoxDecoration(
            color: saved ? Colors.red.shade50 : kPrimary,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: saved ? Colors.red : kPrimary),
          ),
          child: Pressable(
            onTap: () => toggleSaved(id),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, anim) => ScaleTransition(
                  scale: anim,
                  child: FadeTransition(opacity: anim, child: child),
                ),
                child: Row(
                  key: ValueKey(saved),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(saved ? Icons.favorite : Icons.favorite_outline,
                        color: saved ? Colors.red : Colors.white),
                    const SizedBox(width: 8),
                    Text(saved ? 'Tersimpan' : 'Simpan Destinasi',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: saved ? Colors.red : Colors.white)),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
