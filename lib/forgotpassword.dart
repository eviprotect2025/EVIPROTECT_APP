import 'package:flutter/material.dart';

class Forgotpassword extends StatefulWidget {
  const Forgotpassword({super.key});

  @override
  State<Forgotpassword> createState() => _ForgotpasswordState();
}

class _ForgotpasswordState extends State<Forgotpassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 139, 7),
        title: const Text("forgot password",style: TextStyle(fontWeight: FontWeight.bold,
        fontStyle: FontStyle.italic,
        fontSize: 35),),
         centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: Text('*you will recieve password in your registered email address'),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 40, right: 40,bottom: 20),

            child: TextFormField(
              decoration: InputDecoration(
                label: Text("username"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
         
          ElevatedButton(onPressed: (){}, child:Text("submit") )
        ],
      ),
    );
  }
}
