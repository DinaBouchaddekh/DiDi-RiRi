
import 'package:dinalowel/components/CustomDrawer.dart';
import 'package:dinalowel/views/games/GamesGridView.dart';
import 'package:dinalowel/views/games/GamesListView.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Botumnavigation extends StatefulWidget {
  const Botumnavigation({super.key});

  @override
  State<Botumnavigation> createState() => _BotumnavigationState();
  initState(){
  }
}

class _BotumnavigationState extends State<Botumnavigation> {

  @override
  void initState(){
    super.initState();
  }
int pageIndex=0;
List<Widget> interfaces =[GamesGridView(),GamesListView()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("G-Store Esprit", style:TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
      ),
       drawer: CustomDrawer(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pageIndex,
        onTap: (value) {
          setState(() {
            pageIndex = value;
          });
        },
        backgroundColor: Colors.white,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Store"),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "Bibliotheque"),
        ],
      ),
      body: interfaces[pageIndex],
    );
  }
}

