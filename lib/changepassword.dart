import 'package:flutter/material.dart';

class Chanagepassword extends StatelessWidget {
  const Chanagepassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 255, 135, 7),
        title: Text(
          "change password",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
            fontSize: 35,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 40, right: 40,bottom: 20),

            child: TextFormField(
              decoration: InputDecoration(
                label: Text("old password"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 40,right: 40,bottom: 20),
            child: TextFormField(decoration: InputDecoration(label: Text("new passowrd"),border: OutlineInputBorder(
             borderRadius: BorderRadius.circular(15), 
            )),),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 40,right: 40,bottom: 20),
            child: TextFormField(decoration: InputDecoration(label: Text("confirm password"),border: OutlineInputBorder(borderRadius: BorderRadius.circular(15),),),),
          ),
          ElevatedButton(onPressed: (){}, child:Text("submit") )
        ],
      ),
    );
  }
}
