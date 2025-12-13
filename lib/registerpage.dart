import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Registerpage extends StatefulWidget {
  const Registerpage({super.key});

  @override
  State<Registerpage> createState() => _RegisterpageState();
}

class _RegisterpageState extends State<Registerpage> {

  File? profileImage;
  final picker = ImagePicker();
  Future<void> pickImage() async{
    final PickedFile = await picker.pickImage(source: ImageSource.gallery);
    if(PickedFile !=null){
      setState(() {
        profileImage=File(PickedFile.path);
      });
    }
  }

  
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("REGISTRATION",style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),),
        centerTitle: true,
      ),
      body:Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(spacing: 10,
          children: [
            SizedBox(height:30),
            GestureDetector(
             onTap: pickImage
            ,child: CircleAvatar(
             radius: 60,
             backgroundColor: Colors.grey.shade300,
             backgroundImage: 
                  profileImage != null ? FileImage(profileImage!) : null,
              child: profileImage == null
                ? const Icon(Icons.add_a_photo, size: 35,color: Colors.black54,)
                :null,
            ), ),
            const SizedBox(height:30),
            
            
            // Text("REGISTRATION",style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),),
            TextFormField(decoration: InputDecoration(label: Text("name"),
            border: OutlineInputBorder(borderRadius:BorderRadius.circular(15), )),),
             TextFormField(decoration: InputDecoration(label: Text("investigator id"),
            border: OutlineInputBorder(borderRadius:BorderRadius.circular(15), )),),
             TextFormField(decoration: InputDecoration(label: Text("phone"),
            border: OutlineInputBorder(borderRadius:BorderRadius.circular(15), )),),
             TextFormField(decoration: InputDecoration(label: Text("email(username)"),
            border: OutlineInputBorder(borderRadius:BorderRadius.circular(15), )),),
             TextFormField(decoration: InputDecoration(label: Text("address"),
            border: OutlineInputBorder(borderRadius:BorderRadius.circular(15), )),),
             TextFormField(decoration: InputDecoration(label: Text("rank"),
            border: OutlineInputBorder(borderRadius:BorderRadius.circular(15), )),),
             TextFormField(decoration: InputDecoration(label: Text("password"),
            border: OutlineInputBorder(borderRadius:BorderRadius.circular(15), )),),
          ElevatedButton(onPressed: (){}, child: Text("submit",style: TextStyle(color: Colors.black),),style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),),
          
          ],
              ),
        ),
      ));
      
      
  }
}