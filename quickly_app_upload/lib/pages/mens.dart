import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:quickly_app/pages/product_details.dart';

class MensPage extends StatefulWidget {
  const MensPage({super.key});

  @override
  State<MensPage> createState() => _MensPageState();
}

class _MensPageState extends State<MensPage> {

  List products = [];

Future fetchMens() async{
  var response = await http.get(Uri.parse('https://raw.githubusercontent.com/syednihal28/myapi/refs/heads/main/products.json'));
  var result = jsonDecode(response.body);

 setState(() {
    products = result['products'].where(
      (item) => item['gender'] == 'male').toList();
});
}

@override
  void initState() {
    // TODO: implement initState
    super.initState();

    fetchMens();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // app bar start
           SizedBox(height: 29.5,),
            Container(
              height: 55, color: Colors.white,
              child: Row(
                children: [
                  SizedBox(width: 10,),
                  InkWell(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back, color: Colors.black, size: 26,),),

                    Spacer(),

                     InkWell(
                  onTap: (){},
                  child: Icon(Icons.trolley, color: Colors.black, size: 26,)),
                ],
              ),
              ),
              Divider(),

              // main start from here
        products.isEmpty?
        Center(
          child: CircularProgressIndicator(color: Colors.blue,),
        )
      :  Expanded(
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisExtent: 290),
            itemCount: products.length,
            itemBuilder: (context, index){
          return InkWell(
            // on product click //
            onTap: (){
              Navigator.push(context,
              MaterialPageRoute(builder: (context) =>
              FullScreen(
                title: products[index]['title'],
              description: products[index]['description'],
              price: products[index]['price'],
              stock: products[index]['stock'],
              image: products[index]['image'],
              gender: products[index]['gender']
              )));
            },
            child: Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 0.8),
                color: Colors.white,
                borderRadius: BorderRadius.circular(10)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              Image.network(products[index]['image'], height: 150, width: double.infinity,
              fit: BoxFit.contain,),
            
              SizedBox(height: 13,),
            
              Text(products[index]['title'], style: TextStyle(
                fontSize: 16,
                color: Colors.black
              ),),
            
              Spacer(),
            
              Align(
                  alignment: AlignmentGeometry.centerRight,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.purple,
                      borderRadius: BorderRadius.circular(4)
                    ),
                    child: Text(
                      "₹${products[index]['price']}", style: TextStyle(
                        fontSize: 14.5, color: Colors.white
                      ),
                    ),
                  ),
                ),

                //end
                ],
              ),
            ),
          );
          }),
      )

        ],
      ),
    );
  }
}