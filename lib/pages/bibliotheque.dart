import 'package:flutter/material.dart';
import '../entities/game.dart';
import 'product_info.dart';

class Bibliotheque extends StatefulWidget {
  const Bibliotheque({super.key});

  @override
  State<Bibliotheque> createState() => _BibliothequeState();
}

class _BibliothequeState extends State<Bibliotheque> {
  final List<Game> _games = [];
  final String _description =
      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
      "Quisque nisl eros, pulvinar facilisis justo mollis, "
      "auctor consequat urna. Morbi a bibendum metus. "
      "Donec scelerisque sollicitudin enim eu venenatis.";

  @override
  void initState() {
    super.initState();
    _games.add(Game("assets/images/dmc5.jpg", "Devil May Cry 5", _description, 200, 3000));
    _games.add(Game("assets/images/re8.jpg", "Resident Evil VIII", _description, 250, 2000));
    _games.add(Game("assets/images/nfs.jpg", "Need For Speed Heat", _description, 150, 1500));
    _games.add(Game("assets/images/rdr2.jpg", "RDR 2", _description, 180, 1000));
    _games.add(Game("assets/images/fifa.jpg", "FIFA 22", _description, 120, 5000));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bibliothèque")),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemCount: _games.length,
        itemBuilder: (context, index) {
          return ProductInfo(_games[index]);
        },
      ),
    );
  }
}
