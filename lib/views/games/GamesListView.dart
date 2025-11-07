import 'package:dinalowel/entities/Game.dart';
import 'package:flutter/material.dart';

import '../../components/ListViewitem.dart';

class  GamesListView extends StatefulWidget{
  @override
  State<GamesListView> createState() => _GamesState();
}

class _GamesState extends State<GamesListView> {
  List<Game> games = [
Game("Devil may", "its adventure game", 200.00, "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpmbmHVh1IX2I7taOVuF7NLmRCIxzaRx5uZg&s"),
Game("Devil may", "its adventure game", 200.00, "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpmbmHVh1IX2I7taOVuF7NLmRCIxzaRx5uZg&s"),
Game("it takes two", "its adventure game", 100.00, "https://imgs.crazygames.com/battle-arena_16x9/20250922080259/battle-arena_16x9-cover?metadata=none&quality=60&width=412"),
Game("hello", "its adventure game", 100.00, "https://imgs.crazygames.com/battle-arena_16x9/20250922080259/battle-arena_16x9-cover?metadata=none&quality=60&width=412")
  ];

  @override
  Widget build(BuildContext context) {
  return
      Scaffold(
           body:
           Padding(
               padding: const EdgeInsets.all(10.0),
             child: ListView.builder(itemCount: games.length ,itemBuilder: (context,index){
               return Listviewitem(gameImageLink: this.games[index].gameImageLink,
                   gameName: this.games[index].gameName,
                   gamePrice: this.games[index].gamePrice.toString() + "tnd");
             }
             ),
           ));

  }
}