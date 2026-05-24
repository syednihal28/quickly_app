import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:quickly_app/pages/product_details.dart';
import 'package:quickly_app/pages/profile.dart';
import 'package:quickly_app/widgets/Genders.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List offers = [];

  Future offersFetch() async{
    var response = await http.get(Uri.parse('https://raw.githubusercontent.com/syednihal28/myapi/refs/heads/main/HomePage.json'));
    var data = jsonDecode(response.body);

    setState(() {
      offers = data['offers'];
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    offersFetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: 
        Column(
          children: [
            SizedBox(height: 29.5,),
            Container(
              height: 55, color: Colors.blue.shade500,
              child: Row(
                children: [

                SizedBox(width: 35,),
              // title
                Expanded(child: Text('Quickly', style: TextStyle(fontSize: 22, color: Colors.white),)),
              // search icon
                InkWell(
                  onTap: (){},
                  child: Icon(Icons.search, color: Colors.white, size: 30,)),

                SizedBox(width: 15,),
              // cart image
                InkWell(
                  onTap: (){},
                  child: Icon(Icons.trolley, color: Colors.white,)), SizedBox(width: 20,),

                  InkWell(
                    onTap: (){
                      Navigator.push(context,
                       MaterialPageRoute(builder: (context) =>
                        Profile()
                       ));
                    },
                    child: Icon(Icons.person, color: Colors.white, size: 30,),
                  ),

                  SizedBox(width: 15,)
                  // main top row
                ],
              ),
            ),
            // app bar end here //

            // Offers Page start =>
            
          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.purple.shade500,
              borderRadius: BorderRadius.circular(10)
            ),
            child: Column(
              children: [
                Text('LATEST OFFERS', style: TextStyle(fontSize: 33, color: Colors.white),),
              
              SizedBox(height: 30,),

              SizedBox(

  height: 261,

  child: SizedBox(
    height: 261,
    child: ListView.builder(
    
      scrollDirection: Axis.horizontal,
    
      itemCount: offers.length,
    
      itemBuilder: (context, index) {
    
        return InkWell(
          onTap: (){
             Navigator.push(context,
              MaterialPageRoute(builder: (context) =>
              FullScreen(
                title: offers[index]['title'],
              description: offers[index]['description'],
              price: offers[index]['price'],
              stock: offers[index]['stock'],
              image: offers[index]['image'],
              gender: offers[index]['gender']
              )));
          },
          child: Container(
              
            width: 170,
            height: 259,
              
            margin: EdgeInsets.all(8),
              
            padding: EdgeInsets.all(8),
              
            decoration: BoxDecoration(
              
              color: Colors.white,
              
              borderRadius:
                  BorderRadius.circular(15),
              
            ),
              
            child: Column(
              
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              
              children: [
              
                ClipRRect(
              
                  borderRadius:
                      BorderRadius.circular(10),
              
                  child: Image.network(
              
                    offers[index]['image'],
              
                    height: 140,
              
                    width: double.infinity,
              
                    fit: BoxFit.fill,
              
                  ),
              
                ),
              
                SizedBox(height: 11),
              
                Expanded(
                  child: Text(
                    offers[index]['title'], style: TextStyle(
                      fontSize: 15.2, color: Colors.black
                    ),
                  ),
                ),
              
                SizedBox(height: 6),
              
                Align(
                  alignment: AlignmentGeometry.centerRight,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.purple,
                      borderRadius: BorderRadius.circular(4)
                    ),
                    child: Text(
                      "₹${offers[index]['price']}", style: TextStyle(
                      fontSize: 14, color: Colors.white
                      ),
                    ),
                  ),
                ),
              
              ],
            ),
          ),
        );
    
      },
    
    ),
  ),

)
              ],
            ),
          ),
        // Offers End here //

          SizedBox(height: 30,),

Genders()
          // Main Column all Under This
          ]
        )
        )
        );
  }
}