import 'package:facebook/Azhar.dart';
import 'package:facebook/Profile.dart';
import 'package:facebook/Stories.dart';
import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
   Homepage({super.key});

  List name=[
    'Azhar','Azam', 'Wahid', 'Hassan', 'Usama', 'Hamza', 'Mohaimin',
  ];

  List subname=[
    'Just now','10 mint ago', '1 hour', '1 week', 'Nice', 'Welldone', '8days',
  ];

  List dp=[
    'assets/img23.jpg',
    'assets/img4.jpg',
    'assets/img5.jpg',
    'assets/img8.jpg',
    'assets/img12.jpg',
    'assets/img15.jpg',
    'assets/img16.jpg',
  ];

  List text=[
    'Flutter, App Development, Canva',
    'Bringing Functunality to life through code and creativity',
    'Flutter, App Development, Canva',
    'Bringing Functunality to life through code and creativity',
    'Flutter, App Development, Canva',
    'Bringing Functunality to life through code and creativity',
    'Flutter, App Development, Canva',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: Icon(Icons.menu_outlined,color: Colors.white,),
        title: Text('Facebook',style: TextStyle(color: Colors.blue),),
        actions: [
          SizedBox(width: 10,),
          Icon(Icons.add_box_outlined,color: Colors.white,),
          SizedBox(width: 10,),
          Icon(Icons.search_outlined,color: Colors.white,),
          SizedBox(width: 10,),
          Icon(Icons.message_outlined,color: Colors.white,),
          SizedBox(width: 10,),
        ],
      ),
      body:
      SingleChildScrollView(
        child: Column(children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
            Icon(Icons.home_outlined,color: Colors.white,),
            Icon(Icons.tv_outlined,color: Colors.white,),
            Icon(Icons.people_outlined,color: Colors.white,),
            Icon(Icons.notifications_outlined,color: Colors.white,),
            Icon(Icons.people_outlined,color: Colors.white,),
          ],),
          Divider(),

          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Row(children: [
               InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(
                              builder: (context)=>Profile(
                                name: 'Muhammad Usman Awan',
                                dp: 'assets/usman.jpeg',
                                subname: 'Manii',
                                text: 'Flutter, App Development, Canva',
                              )
                          )
                          );
                        },
                 child: CircleAvatar(backgroundImage: AssetImage('assets/usman.jpeg'),),
                      ),

              SizedBox(width: 10,),
              Container(
                height: 30,
                width: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white),
                ),
                child:
                Center(child: Text('Whats on your mind ?',style: TextStyle(color: Colors.white),)),
              ),
              Spacer(),
              Icon(Icons.photo_outlined,color: Colors.green,)
            ],),
          ),

          SizedBox(
            height: 180,
            // width: double.infinity,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: name.length,
                itemBuilder: (context,index){
                  return
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(
                              builder: (context)=>Stories(
                                  name: name[index],
                                  dp: dp[index],
                              )
                          ));
                        },
                        child: Container(
                            padding: EdgeInsets.all(18),
                            height: 250,
                            width: 120,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: AssetImage(dp[index]),
                              ),
                            ),
                            child:
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  SizedBox(height: 30,),
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundImage: AssetImage(dp[index]),
                                  ),
                                  SizedBox(height: 10,),
                                  Text(name[index]),
                                ],
                              ),
                            ),
                          ),
                      );


                }
            ),
          ),
          Divider(),

          SizedBox(
            height: 300,
            child: ListView.builder(
                itemCount: name.length,
                itemBuilder: (context, index){
                  return
                    Column(
                      children: [
                          ListTile(
                              onTap:(){
                                Navigator.push(context, MaterialPageRoute(
                                    builder: (context)=>Azhar(
                                        name: name[index],
                                        subname: subname[index],
                                        dp: dp[index],
                                        text: text[index],
                                    )));
                              },
                            leading: CircleAvatar(backgroundImage: AssetImage(dp[index]),),
                            title: Text(name[index],style: TextStyle(color: Colors.white),),
                            subtitle: Text(subname[index],style: TextStyle(color: Colors.white),),
                            trailing: Icon(Icons.more_vert_outlined,color: Colors.white,),
                        ),

                        Container(
                          height: 500,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.cover,
                                image: AssetImage(dp[index])
                            ),
                          ),
                        ),

                        Row(children: [
                          Icon(Icons.favorite, color: Colors.red,),
                          Icon(Icons.thumb_up, color: Colors.blue,),
                          Icon(Icons.comment_outlined, color: Colors.white,),
                        ],),
                        Divider(),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                          Text('Like',style: TextStyle(color: Colors.white),),
                          Text('Comments',style: TextStyle(color: Colors.white),),
                          Text('Share',style: TextStyle(color: Colors.white),),
                        ],),
                        Divider(),

                      ],
                    );
                }
            ),
          )



        ],),
      ),
    );
  }
}
