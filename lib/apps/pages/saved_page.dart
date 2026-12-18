import 'package:flutter_apps/apps/models/places_models.dart';
import 'package:flutter_apps/apps/models/saved_destinations.dart';
import 'package:flutter_apps/apps/pages/detail_page.dart';
import 'package:flutter_apps/apps/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class SavedPages extends StatelessWidget {
  const SavedPages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tersimpan')),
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
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(8),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      d.image,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stack) => Image.asset(
                        'assets/images/Gunung.jpeg',
                        width: 64,
                        height: 64,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  title: Text(d.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${d.location} • ★ ${d.rating.toStringAsFixed(1)}'),
                  trailing: SaveButton(id: d.id),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailPages(
                        id: d.id,
                        name: d.name,
                        location: d.location,
                        rating: d.rating.toStringAsFixed(1),
                        images: d.image,
                        deskripsi: d.description,
                      ),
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
