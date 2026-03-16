import 'package:flutter/material.dart';

class Stories extends StatelessWidget {
  String name;
  String dp;
   Stories({super.key, required this.name, required this.dp});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        body: 
        SingleChildScrollView(
          child: Column(children: [
            Row(children: [
              Text(name),
            ],),
          

              Container(
                height: 500,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(dp)),
                ),
              )
          
          ],),
        ),
    );
  }
}
