import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:thriftnepal/models/auth_services.dart';
import 'package:thriftnepal/view/homepage.dart';
import 'package:thriftnepal/view/register.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
TextEditingController Email=TextEditingController();
TextEditingController Password=TextEditingController();
 
 @override
  void dispose(){
    Email.dispose();
    Password.dispose(); 
    super.dispose();
  }
//signin 
void signin()async{
  try {
    await authservices.value.signIn(Email: Email.text, Password: Password.text);
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Login Successful!")),

   
  );

 gotohome(context);

  } on FirebaseAuthException catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Login failed!")),
  );
  }
}

gotohome(BuildContext context){
Navigator.push(context, MaterialPageRoute(builder: (context)=>Homepage()));
}




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: <Widget> [
            Image.asset("assets/images/ThriftNepal_Splash_Clean_Mandala.png"),

            Text("Welcome Back",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
          TextField(
            controller: Email,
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
            controller: Password,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.lock),
              labelText: "Password",
              hintText: "Enter password",
              
            ),
          ),
          CheckboxListTile(value:false,
          title:Text("Remember me"),
           onChanged:( newvalue){
            
            
          },
          controlAffinity: ListTileControlAffinity.leading,
          ),
          SizedBox(
            height: 10,
          ),
          ElevatedButton(onPressed: ( ()=>signin()) ,
          style: ElevatedButton.styleFrom(
           // padding: EdgeInsetsGeometry.fromLTRB(170, 15, 200, 20),
            backgroundColor: const Color.fromARGB(255, 204, 84, 50),
            textStyle: TextStyle(color: Colors.red)
          ),
           child: Container(
            
            child: Center(child: Text("sign in",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20, color: Colors.amber),))),
           
           
           ),
           SizedBox(
            height: 10,
           ),
           Text.rich(
          TextSpan(
            text: "Don't have an account? ", style: TextStyle(fontSize: 18,),
            children: [
              TextSpan(
                text: "Register here",style: TextStyle(fontWeight: FontWeight.bold,color: Color.fromARGB(255, 204, 84, 40),),
                recognizer: TapGestureRecognizer()..onTap = (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>  Register()));
                }
              )
            ]
          ),
          
          
           )
        
            
          ],
        ),
      ),
    );
  }
}