import 'package:flutter_apps/apps/models/saved_destinations.dart';
import 'package:flutter_apps/apps/themes/colors.dart';
import 'package:material_ui/material_ui.dart';

class DetailPages extends StatefulWidget {
  final int id;
  final String name;
  final String location;
  final String rating;
  final String images;
  final String deskripsi;
  const DetailPages({
    super.key,
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.images,
    required this.deskripsi
  });

  @override
  State<DetailPages> createState() => _DetailPagesState();
}

class _DetailPagesState extends State<DetailPages> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Destinasi"),
        actions: [SaveButton(id: widget.id)],
      ),
      body: Container(
        child: ListView(
          children: [
            Image.network(widget.images, fit: BoxFit.cover, width: double.infinity, height: 360),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(widget.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.yellow),
                      Text(widget.rating)
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 4), 
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(widget.location, style: TextStyle(fontSize: 14, color: kGrey)),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text("Deskripsi", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(widget.deskripsi),
            ),
          ],
        ),
      ),
    );
  }
}