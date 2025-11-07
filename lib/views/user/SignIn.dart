import 'package:dinalowel/views/Botumnavigation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignIn extends StatefulWidget  {
  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  late String username;
  late String password;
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

           ),
             ElevatedButton(
               style: ElevatedButton.styleFrom(
                 backgroundColor: Colors.blueAccent,

               ), onPressed: () async {
                 //kif tenzel al bouton je vais valider el formulaire elkol
                 if (_formKey.currentState!.validate()){
                   //bech nsavi el state
                   _formKey.currentState!.save();
                   //authentification logic
                   print('Ussername: $username , Password:$password');

                   SharedPreferences prefs= await SharedPreferences.getInstance();
                   prefs.setString("email",username);
                   prefs.setString("passwor",password);


                   Navigator.pushReplacement(context,
                       MaterialPageRoute(builder: (context)=>Botumnavigation()));

                 }
             }, child: Text("Sign in") ,
             ),
             Container(
               child: TextButton(
                   onPressed: (){
                     Navigator.pushNamed(context, '/signUp');
                   },
                   child: Text("Don't have an account?"),
               ),

             )
         ],

       )),
     ) );
  }
}