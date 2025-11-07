import 'package:dinalowel/views/games/GamesGridView.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SignUp extends StatefulWidget  {
  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  late String username;
  late String password;
  late String email;
  late String annee;
  late String adresse;
  final _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
   return Scaffold( appBar: AppBar(
     title: Text("S'authentifier", style:TextStyle(color: Colors.white),
     ),
     backgroundColor: Colors.blueAccent,
     ),
     body:Form(
       key: _formKey,
       child: Center(
         child: Column(
           //espacement entre el image wl texts
           spacing:20,
           children: [
           Image.network
             ("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRpmbmHVh1IX2I7taOVuF7NLmRCIxzaRx5uZg&s",width: 200),
           TextFormField(
             decoration: InputDecoration(
               hintText: "username", border:OutlineInputBorder(),
             ),

             onSaved:(value) {
               username=value! ;
             },
             //controle de saisie ibara
             validator: (value){
               if ( value!.isEmpty){
                 return "username can't be empty" ;
               }
             },
           ),
           TextFormField(
            //bech nrod el password mayetrach netsaml obscureText
             obscureText: true,
             onSaved: (value) => password=value! ,
             validator: (value) {
               if ( value!.isEmpty){
                 return "password can't be empty" ;
               }
             },
             decoration: InputDecoration(hintText: "password",
               border:OutlineInputBorder(), ),

           ),TextFormField(
            //bech nrod el password mayetrach netsaml obscureText
             obscureText: true,
             onSaved: (value) => email=value! ,
             validator: (value) {
               if ( value!.isEmpty && !value.contains('@')){
                 return "verify your email" ;
               }
             },
             decoration: InputDecoration(hintText: "Email",
               border:OutlineInputBorder(), ),

           ),
             TextFormField(
               decoration: InputDecoration(
                 hintText: "annee", border:OutlineInputBorder(),
               ),

               onSaved:(value) {
                 annee=value! ;
               },
               //controle de saisie ibara
               validator: (value){
                 if ( value!.isEmpty){
                   return "annee can't be empty" ;
                 }
               },
             ),
             TextFormField(
               decoration: InputDecoration(
                 hintText: "adresse", border:OutlineInputBorder(),
               ),

               onSaved:(value) {
                 adresse=value! ;
               },
               //controle de saisie ibara
               validator: (value){
                 if ( value!.isEmpty){
                   return "adresse can't be empty" ;
                 }
               },
             ),
             Row(
               children: [
                 ElevatedButton(
                   style: ElevatedButton.styleFrom(
                     backgroundColor: Colors.blueAccent,

                   ), onPressed: () {
                   //kif tenzel al bouton je vais valider el formulaire elkol
                   if (_formKey.currentState!.validate()){
                     //bech nsavi el state
                     _formKey.currentState!.save();
                     //authentification logic
                    Navigator.push(
                         context,
                    MaterialPageRoute(builder: (context) => GamesGridView()),);

                   }
                 }, child: Text("Create account") ,

                 ),
                 ElevatedButton(
                   style: ElevatedButton.styleFrom(
                     backgroundColor: Colors.blueAccent,

                   ), onPressed: () {
                  Navigator.pop(context);
                  },
                   child: Text("cancel") ,
                 ),

               ],
             )
         ],
       )),
   ));

  }
}