import 'package:flutter/material.dart';
import 'package:full_screen_image/full_screen_image.dart';
import 'package:thriftnepal/view/login.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}


class _SplashscreenState extends State<Splashscreen> {

@override
  void initState() {
   Future.delayed(const Duration(seconds: 1),(){
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()),);
   });
    super.initState();
  }


  @override
  


  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FullScreenPage(
          
        child:  Image.asset("assets/images/ThriftNepal_Splash_Clean_Mandala.png"),
        )
      ),
    );
  }
}