import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrcode/wrapper.dart';

class Verification extends StatefulWidget {
  const Verification({super.key});

  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {


  @override
  void initState() {
    sendVerifylink();
    // TODO: implement initState
    super.initState();
  }

  sendVerifylink()async{
final user= FirebaseAuth.instance.currentUser!;
 await user.sendEmailVerification().then((value)=>{
   Get.snackbar("link send","see", snackPosition: SnackPosition.BOTTOM)

 });

  }

  reload()async{
    await FirebaseAuth.instance.currentUser!.reload().then((value)=>{Get.offAll(Wrapper())});
  }


  @override


  Widget build(BuildContext context) {
    return Scaffold(

    );
  }
}
