import 'package:flutter/material.dart';

class Viewprofile extends StatefulWidget {
  const Viewprofile({super.key});

  @override
  State<Viewprofile> createState() => _ViewprofileState();
}

class _ViewprofileState extends State<Viewprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar (backgroundColor: const Color.fromARGB(255, 255, 135, 7),title:Text("Profile",style: TextStyle(fontWeight: FontWeight.bold),
    ) ,
    centerTitle: true,),
      body: SingleChildScrollView(
        child: Column(children: [
          
          Center(child: Padding(
            padding: const EdgeInsets.only(top: 20),
            child: CircleAvatar(radius: 50,child: Icon(Icons.person,),
            ),
          ) ,
          
          ),
          Text("Shukoor",style: TextStyle(fontWeight:FontWeight.bold ),),
        
        
        SizedBox(height: 20),
        Card(
                child: ListTile(
                  leading: Icon(Icons.person, color: Colors.blue),
                  title: Text("Shukoor"),
                  subtitle: Text("Investigator"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.email, color: Colors.blue),
                  title: Text("Shukoor.doe@email.com"),
                ),
              ),
               Card(
                child: ListTile(
                  leading: Icon(Icons.phone, color: Colors.blue),
                  title: Text("+91 9876543210"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.badge, color: Colors.blue),
                  title: Text("ID: INV12345"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.star, color: Colors.blue),
                  title: Text("Rank: SI"),
                ),
              ),
              SizedBox(height: 30,),
              ElevatedButton.icon(onPressed: (){}, icon:Icon(Icons.edit),label:Text("edit profile") , style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                ),)
        
        
        
        ],
        ),
      ),
    );
  }
}