import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:qrcode/verification.dart';

import 'homepage.dart';
import 'login.dart';

class Wrapper extends StatefulWidget {
  const Wrapper({super.key});

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   body:StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(),
       builder: (context,snapshot){
     if(snapshot.connectionState==ConnectionState.waiting){
       return CircularProgressIndicator();
     }
     if(snapshot.hasData){
       final user=snapshot.data!;
       if(user.emailVerified){
         return Homepage();
       }else{
         return Verification();
       }
     }else{
       return LoginPage();
     }
       })
    );
  }
}
