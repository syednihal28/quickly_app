import 'package:flutter/material.dart';
import 'package:quickly_app/pages/mens.dart';
import 'package:quickly_app/pages/womens.dart';

class Genders extends StatefulWidget {
  const Genders({super.key});

  @override
  State<Genders> createState() => _GendersState();
}

class _GendersState extends State<Genders> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white
      ),
      child: Column(
        children: [
          Text('SHOP BY GENDER', style: TextStyle(
            fontSize: 33,
            color: Colors.blue
          ),
          ),

          SizedBox(height: 20,),

          Container(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      InkWell(
                        child: Container(
                          margin: EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            child: Image.asset('assets/man.png', height: 270, width: 160, fit: BoxFit.fill,),
                          ),
                        ),
                        onTap: (){
                      Navigator.push(context,
                       MaterialPageRoute(builder: (context) =>
                        MensPage()
                       ));
                        },
                      ),
                  
                      SizedBox(height: 2,),
                  
                      Text('MEN', style: TextStyle(
                        fontSize: 16,
                        color: Colors.black
                      ),),
                    ],
                  ),
                ),
                // men end

                 Expanded(
                   child: Column(
                    children: [
                      InkWell(
                        child: Container(
                          margin: EdgeInsets.all(5),
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            child: Image.asset('assets/women.png', height: 270, width: 160, fit: BoxFit.fill,),
                          ),
                        ),
                        onTap: (){
                      Navigator.push(context,
                      MaterialPageRoute(builder: (context) =>
                      WomensPage()));
                        },
                      ),
                   
                      SizedBox(height: 2,),
                   
                      Text('WOMEN', style: TextStyle(
                        fontSize: 16,
                        color: Colors.black
                      ),),
                    ],
                                   ),
                 ),
                // women end
              ],
            ),
          ),
        
SizedBox(height: 100,),

Container(
  margin: EdgeInsets.all(10),
  child: Text(
  'MADE BY SYED NIHAL',
  style: TextStyle(
    fontSize: 15,
    color: Colors.grey.shade500
  ),
),)

        // end here
        ],
      ),
    );
  }
}