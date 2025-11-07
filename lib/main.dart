import 'package:dinalowel/components/CustomDrawer.dart';
import 'package:dinalowel/views/Botumnavigation.dart';
import 'package:dinalowel/views/games/GamesGridView.dart';
import 'package:dinalowel/views/games/GamesListView.dart';
import 'package:dinalowel/views/user/SignIn.dart';
import 'package:dinalowel/views/user/SignUp.dart';
import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp  extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "G-Store Esprit",
        routes:
        { "/" : (context) => SignIn(),

        }

      );
  }
}

