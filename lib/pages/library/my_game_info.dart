import 'package:flutter/material.dart';

import '../../entities/game.dart';
import '../product_details.dart';

class MyGameInfo extends StatelessWidget {
  final Game _game;

  const MyGameInfo(this._game, {super.key});

  @override
  Widget build(BuildContext context) {
 extends StatelessWidget {
  final Game _game;

  const MyGameInfo(this._game, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ProductDetails(
                  _game.image,
                  _game.title,
                  _game.description,
                  _game.price,
                  _game.quantity,
                  ),
      ),
                ),
      ),
            );
          },
          child:
          child: Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(10, 10, 20, 10),
              child: Image.asset(_game.image, width: 155, height: 58),
              ),
      ),
            Text(_game.title)
          ],
          ),
      ),
        ),
      ),
    );
  }
}