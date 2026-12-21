import 'dart:math';

import 'package:flutter_apps/apps/models/flight_data.dart';
import 'package:flutter_apps/apps/models/places_models.dart';
import 'package:flutter_apps/apps/themes/colors.dart';
import 'package:flutter_apps/apps/widgets/animated_widgets.dart';
import 'package:material_ui/material_ui.dart';

class FlightBookingPage extends StatefulWidget {
  final Destination destination;
  const FlightBookingPage({super.key, required this.destination});

  @override
  State<FlightBookingPage> createState() => _FlightBookingPageState();
}

class _FlightBookingPageState extends State<FlightBookingPage> {
  // Asal yang sama dengan bandara tujuan tidak ditampilkan.
  late final List<({String code, String city})> _origins =
      origins.where((o) => o.code != widget.destination.airportCode).toList();
  late String _origin = _origins.first.code;
  late DateTime _date = DateTime.now().add(const Duration(days: 7));
  int _passengers = 1;
  bool _business = false;
  int? _slot;

  Destination get _dest => widget.destination;

  String _cityOf(String code) => origins.firstWhere((o) => o.code == code).city;

  int _fare(int slotIndex) => fareFor(
        originCode: _origin,
        destination: _dest,
        slot: flightSlots[slotIndex],
        business: _business,
      );

  int? get _total => _slot == null ? null : _fare(_slot!) * _passengers;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  void _book() {
    final slot = flightSlots[_slot!];
    final random = Random();
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final code = 'TRV${List.generate(5, (_) => chars[random.nextInt(chars.length)]).join()}';
    final total = _total!;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 600),
              curve: Curves.elasticOut,
              builder: (context, v, child) => Transform.scale(scale: v, child: child),
              child: const CircleAvatar(
                radius: 34,
                backgroundColor: Color(0xFFE6F6EC),
                child: Icon(Icons.check_rounded, size: 40, color: Colors.green),
              ),
            ),
            const SizedBox(height: 14),
            const Text('Pemesanan Berhasil',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text('Kode booking: $code',
                style: TextStyle(color: kPrimary, fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 18),
            _summaryRow('Rute', '$_origin → ${_dest.airportCode}'),
            _summaryRow('Tanggal', formatDate(_date)),
            _summaryRow('Berangkat', '${slot.time} (${slot.label})'),
            _summaryRow('Penumpang', '$_passengers orang'),
            _summaryRow('Kelas', _business ? 'Bisnis' : 'Ekonomi'),
            const Divider(height: 24),
            _summaryRow('Total', formatRupiah(total), bold: true),
            const SizedBox(height: 12),
            Text(
              'Ini simulasi untuk demo aplikasi: tidak ada pembayaran atau tiket sungguhan yang dibuat.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: kGrey),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                onPressed: () {
                  Navigator.pop(sheetContext);
                  Navigator.pop(context);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: kPrimary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Selesai', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: kGrey)),
          Flexible(
            child: Text(value,
                textAlign: TextAlign.right,
                style: TextStyle(
                    fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
                    fontSize: bold ? 17 : 14)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = _total;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F9),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildHeader(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadeSlideIn(
                  delay: const Duration(milliseconds: 100),
                  child: _card('Berangkat dari', _buildOrigins()),
                ),
                FadeSlideIn(
                  delay: const Duration(milliseconds: 180),
                  child: _card('Detail Perjalanan', _buildDetails()),
                ),
                FadeSlideIn(
                  delay: const Duration(milliseconds: 260),
                  child: _sectionLabel('Pilih Jadwal Penerbangan'),
                ),
                for (var i = 0; i < flightSlots.length; i++)
                  FadeSlideIn(
                    key: ValueKey('$_origin-$i'),
                    delay: Duration(milliseconds: 300 + 80 * i),
                    child: _buildFlightCard(i),
                  ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .08),
                blurRadius: 16,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Total ($_passengers penumpang)',
                        style: TextStyle(color: kGrey, fontSize: 12)),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: Text(
                        total == null ? 'Pilih jadwal' : formatRupiah(total),
                        key: ValueKey(total),
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 52,
                child: FilledButton(
                  onPressed: total == null ? null : _book,
                  style: FilledButton.styleFrom(
                    backgroundColor: kPrimary,
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Pesan Tiket',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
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
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 28),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    tooltip: 'Kembali',
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                  ),
                  const Text('Pesan Tiket Pesawat',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _airport(_origin, _cityOf(_origin)),
                  const _FlyingPlane(),
                  _airport(_dest.airportCode, _dest.airportCity),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _airport(String code, String city) {
    return Column(
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          transitionBuilder: (child, anim) => FadeTransition(
            opacity: anim,
            child: ScaleTransition(scale: anim, child: child),
          ),
          child: Text(code,
              key: ValueKey(code),
              style: const TextStyle(
                  fontSize: 34, fontWeight: FontWeight.w800, color: Colors.white)),
        ),
        Text(city, style: TextStyle(color: Colors.white.withValues(alpha: .85))),
      ],
    );
  }

  Widget _sectionLabel(String text) => Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 12),
        child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
      );

  Widget _card(String title, Widget child) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _chip(String label, bool active, VoidCallback onTap) {
    return Pressable(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: active ? kPrimary : const Color(0xFFF4F7F9),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
            style: TextStyle(
                fontWeight: FontWeight.w700, color: active ? Colors.white : Colors.black87)),
      ),
    );
  }

  Widget _buildOrigins() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final o in _origins)
          _chip('${o.city} (${o.code})', o.code == _origin, () => setState(() => _origin = o.code)),
      ],
    );
  }

  Widget _buildDetails() {
    return Column(
      children: [
        Pressable(
          onTap: _pickDate,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F7F9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(Icons.calendar_month_rounded, color: kPrimary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(formatDate(_date),
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
                Icon(Icons.chevron_right_rounded, color: kGrey),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Icon(Icons.people_alt_rounded, color: kPrimary),
            const SizedBox(width: 12),
            const Expanded(
              child: Text('Penumpang', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
            IconButton(
              tooltip: 'Kurangi',
              onPressed: _passengers > 1 ? () => setState(() => _passengers--) : null,
              icon: const Icon(Icons.remove_circle_outline_rounded),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
              child: Text('$_passengers',
                  key: ValueKey(_passengers),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            ),
            IconButton(
              tooltip: 'Tambah',
              onPressed: _passengers < 9 ? () => setState(() => _passengers++) : null,
              icon: const Icon(Icons.add_circle_outline_rounded),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Icon(Icons.airline_seat_recline_extra_rounded, color: kPrimary),
            const SizedBox(width: 12),
            const Expanded(child: Text('Kelas', style: TextStyle(fontWeight: FontWeight.w700))),
            _chip('Ekonomi', !_business, () => setState(() => _business = false)),
            const SizedBox(width: 8),
            _chip('Bisnis', _business, () => setState(() => _business = true)),
          ],
        ),
      ],
    );
  }

  Widget _buildFlightCard(int i) {
    final slot = flightSlots[i];
    final selected = _slot == i;
    return Pressable(
      onTap: () => setState(() => _slot = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? kPrimary.withValues(alpha: .08) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? kPrimary : Colors.transparent, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              slot.label == 'Pagi'
                  ? Icons.wb_twilight_rounded
                  : slot.label == 'Siang'
                      ? Icons.wb_sunny_rounded
                      : Icons.nights_stay_rounded,
              color: kPrimary,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(slot.time,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  Text('$_origin → ${_dest.airportCode} • ${slot.label}',
                      style: TextStyle(color: kGrey, fontSize: 13)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(formatRupiah(_fare(i)),
                    style: TextStyle(
                        fontWeight: FontWeight.w800, fontSize: 16, color: kPrimary)),
                Text('/ orang', style: TextStyle(color: kGrey, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Pesawat yang bergerak berulang di antara dua bandara.
class _FlyingPlane extends StatefulWidget {
  const _FlyingPlane();

  @override
  State<_FlyingPlane> createState() => _FlyingPlaneState();
}

class _FlyingPlaneState extends State<_FlyingPlane> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 30,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => Stack(
          alignment: Alignment.center,
          children: [
            Container(height: 2, color: Colors.white38),
            Align(
              alignment: Alignment(-1 + 2 * _controller.value, 0),
              child: const Icon(Icons.flight_rounded, color: Colors.white, size: 26),
            ),
          ],
        ),
      ),
    );
  }
}
