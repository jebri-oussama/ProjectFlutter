import 'package:flutter/material.dart';

import '../../entities/game.dart';
import '../product_details.dart';

class ProductInfo extends StatelessWidget {
  final Game _game;

  const ProductInfo(this._game, {super.key});

  @override
  Widget build(BuildContext context) {
 extends StatelessWidget {
  final Game _game;

  const ProductInfo(this._game, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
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
    );
        },
        child:
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.all(10),
            child: Image.asset(
              _game.image,
              width: 200,
              height: 110,
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_game.title),
              Text(
                "${_game.price} TND",
                textScaleFactor: 2,
              )
            ],
          )
        ],
      ),
        ),
    );
  }
}
