import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
      title: Text("Sasto Bazaar") ,
      backgroundColor: const Color.fromARGB(255, 204, 84, 50),
     ),
     body: Container(
      child: Column(
        children: [
          SearchBar(
            leading: const Icon(Icons.search),
            hintText: "search",
          //hintStyle: Icon(Icons.search),
          ),
          SizedBox(
            height: 10,
          ),
          Text("New Arrivals",style: TextStyle(fontWeight: FontWeight.bold,),)
        ],
      ),
     ),
    //body: GridView(gridDelegate: ),

    );
  }
}