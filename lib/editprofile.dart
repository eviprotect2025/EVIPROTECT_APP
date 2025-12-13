import 'package:flutter/material.dart';

class Editprofile extends StatefulWidget {
  const Editprofile({super.key});

  @override
  State<Editprofile> createState() => _EditprofileState();
}

class _EditprofileState extends State<Editprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color.fromARGB(255, 255, 135, 7),title: Text("edit profile",style: TextStyle(fontWeight: FontWeight.bold),),
      centerTitle: true,),
      body: Column(children: [
        TextFormField(decoration: InputDecoration(prefixIcon: Icon(Icons.person)),)
      ],),
    );
  }
}