//import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:thriftnepal/models/auth_services.dart';
import 'package:thriftnepal/models/firebaseauth.dart';
import 'package:thriftnepal/view/login.dart';
//import 'package:thriftnepal/models/auth_services.dart';
//import 'package:thriftnepal/models/auth.dart';
//import 'package:thriftnepal/view/login.dart';

class Register extends StatefulWidget {
   Register({super.key});

 

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  
  bool? ischecked= false;
  //bool? islogin=false;
//final _auth= AuthServices();

final _name=TextEditingController();
final _email= TextEditingController();
final _password=TextEditingController();
final _phone = TextEditingController();
final formKey = GlobalKey<FormState>();
String errorMessage = '*';



@override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _phone.dispose();
  }

  void Register() async{
    try {
      await authservices.value.createAccount(Email: _email.text, Password: _password.text);
    ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Signup Successful!")),
  );
   
    }
    on FirebaseAuthException catch (e) {
     ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Signup failed!")),
  );
      
    }

  
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
          },
        ),
        backgroundColor:  Color.fromARGB(255, 204, 84, 40),
        title: Text("Thrift Nepal"),
        ),
     
      body: SingleChildScrollView(
        child: Center(
          child: Padding( 
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Image.asset("assets/images/Screenshot 2025-11-28 at 17.15.20.png"),
            
                 Text("Register Here",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25, color: Color.fromARGB(255, 204, 84, 40), ),),
                SizedBox(
              height: 10,
            ),
             TextField(
              controller: _name,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
                labelText: "fullname",
                hintText: "Enter your fullname",
                
              ),
            ),
              SizedBox(
              height: 10,
            ),
            
            TextField(
              controller: _email,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
                labelText: "Email",
                hintText: "Enter a valid email",
                
              ),
            ),
             SizedBox(
              height: 10,
            ),
            
            TextField(
               controller: _phone,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
                labelText: "Phone Number",
                hintText: "Enter a valid email",
                
              ),
            ),
            SizedBox(
              height: 10,
            ),
             TextField(
             controller: _password,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
                labelText: "Password",
                hintText: "Enter Password",
                
              ),
            ),
            SizedBox(
              height: 10,
            ),
             TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
                labelText: "Confirm Password",
                hintText: "Confirm Password",
                
              ),
            ),
            SizedBox(
              height: 10,
            ),
              
              CheckboxListTile(value: ischecked, 
              title: Text("I agree to terms and conditions",style: TextStyle(fontSize: 18,color: Colors.blueAccent.shade400),),
              activeColor:  Color.fromARGB(255, 204, 84, 40), 

              onChanged: (newbool){
                setState(() {
                  ischecked=newbool;
                });
              },
             
              controlAffinity: ListTileControlAffinity.leading,
              )  ,


           ElevatedButton(
             style: ElevatedButton.styleFrom(
              backgroundColor:  Color.fromARGB(255, 204, 84, 40),
             ),
              onPressed: ()async{
             // await authmethod().signup(email: _email.text, password: _password.text, name: _name.text, phone: _phone.text);
              Register();
              },

               child: Center(
                
              child: Text("sign in" , style: TextStyle( fontSize: 20, fontWeight: FontWeight.bold,color: Colors.black),),
            )),


               Text.rich(
                TextSpan(
                  text: "Already have an account?", style: TextStyle(fontSize: 18),
                  children: [
                    TextSpan(
                      text: " Login",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Color.fromARGB(255, 204, 84, 40),),
                      recognizer: TapGestureRecognizer()..onTap=(){
                         
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>  Login()));
                
                      }
                    )
                  ]
               )

               )     
              ],
            ),
          ),
        ),
      ),
    );
  }
/*  _signup() async{
   final user= await _auth.createUserWithEmailAndPassword(_email.text,_password.text);
  if (user!=null) {
    print("user created");
  }
 }*/
}