import 'package:flutter_apps/apps/models/places_models.dart';
import 'package:flutter_apps/apps/models/saved_destinations.dart';
import 'package:flutter_apps/apps/pages/detail_page.dart';
import 'package:flutter_apps/apps/themes/colors.dart';
import 'package:flutter_apps/apps/widgets/animated_widgets.dart';
import 'package:material_ui/material_ui.dart';

class SavedPages extends StatelessWidget {
  const SavedPages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F9),
      appBar: AppBar(
        title: const Text('Tersimpan', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: const Color(0xFFF4F7F9),
        surfaceTintColor: Colors.transparent,
      ),
      body: ValueListenableBuilder<Set<int>>(
        valueListenable: savedIds,
        builder: (context, ids, _) {
          final saved = destinations.where((d) => ids.contains(d.id)).toList();

          if (saved.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_outline, size: 64, color: kGrey),
                  const SizedBox(height: 12),
                  const Text(
                    'Belum ada destinasi tersimpan',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text('Ketuk ikon hati untuk menyimpan', style: TextStyle(color: kGrey)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: saved.length,
            itemBuilder: (context, index) {
              final d = saved[index];
              return FadeSlideIn(
                key: ValueKey(d.id),
                delay: Duration(milliseconds: 80 * index),
                child: Pressable(
                  onTap: () => openDestination(context, d, 'saved-${d.id}'),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: .08),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: SizedBox(
                            width: 88,
                            height: 88,
                            child: Hero(
                              tag: 'saved-${d.id}',
                              child: DestinationImage(url: d.image),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(d.name,
                                  style: const TextStyle(
                                      fontSize: 17, fontWeight: FontWeight.w800)),
                              const SizedBox(height: 4),
                              Text(d.location, style: TextStyle(color: kGrey)),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(Icons.star_rounded, size: 16, color: Colors.amber),
                                  const SizedBox(width: 4),
                                  Text(d.rating.toStringAsFixed(1),
                                      style: const TextStyle(fontWeight: FontWeight.w700)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SaveButton(id: d.id),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
