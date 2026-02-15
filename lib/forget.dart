import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Forget extends StatefulWidget {
  const Forget({super.key});

  @override
  State<Forget> createState() => _ForgetState();
}

class _ForgetState extends State<Forget> {

TextEditingController email=TextEditingController();

reset()async{
  try{

    if(email.text.isEmpty){
      Get.snackbar("error", "No email found");
      return;
    }

    await FirebaseAuth.instance.sendPasswordResetEmail(email: email.text);
    Get.snackbar("success",'password reset link sent', snackPosition: SnackPosition.BOTTOM);
    Get.back();

  }on FirebaseAuthException catch(e){
    Get.snackbar("error", e.message?? "Failed");

  }catch(e){
    Get.snackbar("error", "hmm");
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body:Column(
        children: [
          TextField(controller:email),
          ElevatedButton(onPressed: (()=>reset()), child: Text('Send reset link '))
        ],
      )

    );
  }
}
