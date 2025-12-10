import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class authmethod {
  final FirebaseFirestore _firebaseFirestore=FirebaseFirestore.instance;
  final FirebaseAuth _Auth=FirebaseAuth.instance;

Future <String>signup({
  required String email,
  required String password,
  required String name,
  required String phone,
}) 
async{
  try {
    if (email.isEmpty|| password.isEmpty || name.isEmpty|| phone.isEmpty){
      return "please enter all fields";
    }
    UserCredential _cred= await _Auth.createUserWithEmailAndPassword(
      email: email, 
      password: password);

  await _firebaseFirestore.collection("users").doc(_cred.user!.uid).set({
  "name": name,
  "uid": _cred.user!.uid,
  "email": email,
  "createdAt": FieldValue.serverTimestamp(), // stores server time
});

await _Auth.signInWithEmailAndPassword(
      email: email, 
      password: password);
return "success";

  } catch (e) {
    return(e.toString());
    
  }
}

//login 
Future <String>loginuser({
  required String email,
  required String password,
 
}) 
async{
  try {
    if (email.isEmpty|| password.isEmpty ){
      return "please enter all fields";
    }
    await _Auth.signInWithEmailAndPassword(
      email: email, 
      password: password);

  /*await _firebaseFirestore.collection("users").doc(_cred.user!.uid).set({
  "name": name,
  "uid": _cred.user!.uid,
  "email": email,
  "createdAt": FieldValue.serverTimestamp(), // stores server time
});*/

await _Auth.signInWithEmailAndPassword(
      email: email, 
      password: password);
return "success";

  } catch (e) {
    return(e.toString());
    
  }
}


//logout 
Future<void>signOut()async{
  await _Auth.signOut();
}


}