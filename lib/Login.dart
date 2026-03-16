import 'package:facebook/Homepage.dart';
import 'package:facebook/Signup.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
          backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.all(20),
            height: 500,
            //width: 400,
            decoration: BoxDecoration(
              color: Colors.white,
            ),
            child:
            Column(
              children: [
                SizedBox(height: 50,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('LOGIN', style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                  ],),

                SizedBox(height: 40,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      margin: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.black),
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.email_outlined,),
                          hintText: 'Enter your email',
                          hintStyle: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                  ],
                ),

                Column(children: [
                  Container(
                    margin: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.black),
                    ),
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.lock_outline),
                        hintText: 'Password',
                        hintStyle: TextStyle(color: Colors.black),
                      ),
                    ),
                  )
                ],),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_box),
                    Text('Remember me'),
                  ],),

                Column(children: [
                  Container(
                    margin: EdgeInsets.all(20),
                    width: 500,
                    decoration: BoxDecoration(color: Colors.pinkAccent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context){
                            return Homepage();
                          }
                      ));
                    },
                        icon: Text('Login',style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),)),
                  )
                ],),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Not a Remember?'),
                    TextButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(
                          builder: (context){
                            return Signup();
                          }
                      ));
                    },
                        child: Text('SignUp', style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)),
                  ],)


              ],
            ),

          ),
        ],
      ),
    );
  }
}
