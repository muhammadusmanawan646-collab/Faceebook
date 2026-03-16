import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  String name;
  String subname;
  String dp;
  String text;
   Profile({super.key, required this.name, required this.dp, required this.subname, required this.text});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: 
      SingleChildScrollView(
        child: Column(children: [
           Container(
                    height: 500,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(dp)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  ListTile(
                    leading: CircleAvatar(backgroundImage: AssetImage(dp),),
                    title: Text(name,style: TextStyle(color: Colors.white),),
                    subtitle: Text(subname,style: TextStyle(color: Colors.white),),
                    trailing: Icon(Icons.keyboard_arrow_up_sharp,color: Colors.white,),
                  ),

        
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
            Text(text,style: TextStyle(color: Colors.white),),
          ],)
        
        ],),
      ),
    );
  }
}
