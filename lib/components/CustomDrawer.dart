import 'package:dinalowel/views/user/SignIn.dart';
import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

  return Drawer(
    child: ListView(

      children: [
        DrawerHeader(child: Image.asset("Assets/images/logo.jpg")),
        ListTile(
          leading: IconButton(onPressed: () {}, icon: Icon(Icons.person)),
          title: Text("Update Profile"),
        ),
        ListTile(
          leading: IconButton(onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => SignIn()),
            );
          }, icon: Icon(Icons.logout)),
          title: Text("Logout"),
        ),
      ],
    ),
    );
}}
