import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quickly_app/pages/HomePage.dart';
import 'package:http/http.dart' as http;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  Map data = {};

  Future appVerification() async{
    var response = await http.get(Uri.parse('https://raw.githubusercontent.com/syednihal28/myapi/refs/heads/main/appstatus.json'));
    var result = jsonDecode(response.body);

    setState(() {
      
 data = result;

      if(data['status'] == true){
          Future.delayed(Duration(seconds: 5), (){
    Navigator.pushReplacement(context,
    MaterialPageRoute(builder: (context) =>
      HomePage()
    ));
  });
      } else {
        showDialog(
          barrierDismissible: data['cancleable'],
          context: context,
         builder: (context) =>
         AlertDialog(
          title: Text(data['title']),
          content: Text(data['msg']),
          actions: [
            TextButton(onPressed: (){
              SystemNavigator.pop();
            }, child: Text('EXIT'))
          ],
         ));
      }
    });
  }

@override
  void initState() {
  
    super.initState();

  appVerification();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          SizedBox(
            height: double.infinity, width: double.infinity,
            child: Image.asset('assets/splash.png', fit: BoxFit.cover,)),

            Center(
              child: Column(
                children: [
                  SizedBox(height: 100,),
                  Image.asset('assets/appicon.png', height: 290, width: 290,),

                  Spacer(flex: 2,),

                  Text('Made By Syed Nihal', style: TextStyle(
                    color: Colors.white, fontSize: 22
                  ),),

                Spacer(),

                  LinearProgressIndicator(
                    backgroundColor: Colors.transparent,
                    color: Colors.pink.shade300,
                  )
                ],
              ),
            )
        ],
      ),
    );
  }
}