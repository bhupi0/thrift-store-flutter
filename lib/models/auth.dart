import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  final FirebaseFirestore _firebaseFirestore=FirebaseFirestore.instance;
  final _auth= FirebaseAuth.instance;
  Future <User?> createUserWithEmailAndPassword(String email,String password)async{
    try {
       final cred= await _auth.createUserWithEmailAndPassword(email: email, password: password);
  return cred.user;
  } 
    catch (e) {
      print("hjhhhhh");
      
    }
    return null;
}
  
  Future <User?> loginWithEmailAndPassword(String email,String password)async{
    try {
       final cred= await _auth.signInWithEmailAndPassword(email: email, password: password);
  return cred.user;
  } 
    catch (e) {
      print("hjhhhhh");
      
    }
     return null;
}

Future <void> signout()async{
  try {
    await _auth.signOut();
  } catch (e) {
    log("something wrong");
  }
}
}
 
  
