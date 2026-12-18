import 'package:material_ui/material_ui.dart';

/// ID destinasi yang disimpan pengguna (hanya selama aplikasi berjalan).
final ValueNotifier<Set<int>> savedIds = ValueNotifier<Set<int>>({});

void toggleSaved(int id) {
  // Set baru supaya ValueNotifier memberi tahu pendengarnya.
  final next = {...savedIds.value};
  if (!next.remove(id)) next.add(id);
  savedIds.value = next;
}

class SaveButton extends StatelessWidget {
  final int id;
  final Color? color;
  const SaveButton({super.key, required this.id, this.color});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Set<int>>(
      valueListenable: savedIds,
      builder: (context, ids, _) {
        final saved = ids.contains(id);
        return IconButton(
          tooltip: saved ? 'Hapus dari Tersimpan' : 'Simpan',
          onPressed: () => toggleSaved(id),
          icon: Icon(
            saved ? Icons.favorite : Icons.favorite_outline,
            color: saved ? Colors.red : color,
          ),
        );
      },
    );
  }
}
