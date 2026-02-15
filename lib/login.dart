import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrcode/signup.dart';

import 'forget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {


  TextEditingController email= TextEditingController();
  TextEditingController password =TextEditingController();

  bool isloading= false;

  signIn()async{

    setState(() {
      isloading= true;
    });

    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: email.text, password: password.text);

    }on FirebaseAuthException catch(e){
      Get.snackbar("error", e.code);

    }catch(e){
      Get.snackbar("error", e.toString());
    }

    setState(() {
      isloading=false;
    });
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body:Column(
       children: [
         TextField(controller:email),
         TextField(controller:password),
         ElevatedButton(onPressed: (()=>signIn()),
             child: Text('Sign In')),
         ElevatedButton(onPressed: (()=>Get.to(Signup())), child: Text('Sign Up')),
         ElevatedButton(onPressed: (()=>Get.to(Forget())), child: Text('Forget pass'))
       ],

     )
    );
  }
}
