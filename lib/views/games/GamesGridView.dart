import 'package:dinalowel/components/GridViewitem.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../entities/Game.dart';

class GamesGridView extends StatelessWidget {

  List<Game> games = [
    Game("Devil may", "its adventure game", 200.00, "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpmbmHVh1IX2I7taOVuF7NLmRCIxzaRx5uZg&s"),
    Game("Devil may", "its adventure game", 200.00, "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpmbmHVh1IX2I7taOVuF7NLmRCIxzaRx5uZg&s"),
    Game("it takes two", "its adventure game", 100.00, "https://imgs.crazygames.com/battle-arena_16x9/20250922080259/battle-arena_16x9-cover?metadata=none&quality=60&width=412"),
    Game("hello", "its adventure game", 100.00, "https://imgs.crazygames.com/battle-arena_16x9/20250922080259/battle-arena_16x9-cover?metadata=none&quality=60&width=412")
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: GridView.builder(itemCount: games.length ,itemBuilder: (context,index){
         return Gridviewitem(gameImageLink: this.games[index].gameImageLink,
             gameName: this.games[index].gameName,
             gamePrice: this.games[index].gamePrice.toString() + "tnd");


  },
         // cross = akes el element
         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
           //nomre de colonne
             crossAxisCount: 2,
           crossAxisSpacing: 12,
           mainAxisSpacing: 12,
           //nobre de ligne
           mainAxisExtent: 155,

         )),
       );
    }
}