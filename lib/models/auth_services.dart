import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
ValueNotifier<AuthServices> authservices=ValueNotifier(AuthServices());

class AuthServices
 {
  final FirebaseAuth firebaseAuth=FirebaseAuth.instance;
  User? get currentUser=> firebaseAuth.currentUser;
  Stream<User?> get authstatechanges =>firebaseAuth.authStateChanges();

  Future <UserCredential> signIn({
    required String Email,
    required String Password,
  }) async{
    return await firebaseAuth.signInWithEmailAndPassword(email: Email, password: Password,);
  }
 Future <UserCredential> createAccount({
    required String Email,
    required String Password,
    
  }) async{
    return await firebaseAuth.createUserWithEmailAndPassword(email: Email, password: Password);
  }

Future<void>signout()async
{
  await firebaseAuth.signOut();
}

Future <void> resetpassword({
required String Email,

})
async{
  await firebaseAuth.sendPasswordResetEmail(email: Email);
}
}
