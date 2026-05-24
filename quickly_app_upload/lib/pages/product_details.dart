import 'package:flutter/material.dart';

class FullScreen extends StatefulWidget {

   String title;
  String description;
   dynamic stock;
   String price;
   String image;
   dynamic gender;

   FullScreen({super.key,
  required this.title,
  required this.description,
  required this.price,
  required this.stock,
  required this.gender,
  required this.image,
  });

  @override
  State<FullScreen> createState() => _FullScreenState();
}

class _FullScreenState extends State<FullScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(height: 29.5,),
            Container(
              height: 55, color: Colors.blue.shade500,
              child: Row(
                children: [

                SizedBox(width: 35,),
              // title
                Expanded(child: Text('Cart', style: TextStyle(fontSize: 22, color: Colors.white),)),
                

                SizedBox(width: 15,),
              // cart image
                InkWell(
                  onTap: (){},
                  child: Icon(Icons.trolley, color: Colors.white,)), SizedBox(width: 20,),

                  InkWell(
                    onTap: (){},
                    child: Icon(Icons.person, color: Colors.white, size: 30,),
                  ),

                  SizedBox(width: 15,)
                  // main top row
                ],
              ),
            ),
            // app bar end here


          // image view

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      width: 0.3,
                      color: Colors.grey.shade800)
                  ),
                  margin: EdgeInsets.all(20),
                  padding: EdgeInsets.all(4),
                height: 300,
                child: ClipRRect(
                  child: Image.network(widget.image, width: double.infinity,),
                ),
                ), 

              // down part container, remove height later
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      width: double.infinity,
                      //height: 1440,
                      margin: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          width: 0.3,
                          color: Colors.grey.shade800)
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              // title main
                              Container(
                                margin: EdgeInsets.all(15),
                                child: Align(
                                  alignment: AlignmentGeometry.topLeft,
                                  child: Text(widget.title, style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold
                                  ),),
                                ),
                              ),
                                              
                              Spacer(),
                              // price container and text
                               Align(
                                alignment: AlignmentGeometry.topRight,
                                 child: Container(
                                  margin: EdgeInsets.all(10),
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.purple,
                                    borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: Text("₹ ${widget.price}", style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold
                                  ),),
                                  ),
                               ),
                            ],
                          ),

                          SizedBox(height: 20),

                          if(widget.stock == 0)
                          Text('Out of Stock', style: TextStyle(fontSize: 16, color: Colors.red),)
                          else
                          Row(
                            children: [
                              Text('    Available Stock : ', style: TextStyle(color: Colors.green, fontSize: 16),),
                              Text(widget.stock, style: TextStyle(color: Colors.green, fontSize: 16, fontWeight: FontWeight.bold),),
                            ],
                          ),

                          SizedBox(height: 50,),

                                      ExpansionTile(title: Text('Description', style: TextStyle(
              fontSize: 17, color: Colors.grey.shade900
            ),),
            children: [
              SizedBox(height: 20,),
             Text(widget.description),
             SizedBox(height: 20,)
            ],
            )
                        ],
                      ),
                    ),
                  ),
                ),

            //main end here
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(3),
        child: Row(
          children: [
        Expanded(child: 
        ElevatedButton.icon(onPressed: (){
          if(widget.stock == 0){
            SnackBar(content: Text('Sorry this is Out of Stock', style: TextStyle(
              color: Colors.white
            ),
            ),
            backgroundColor: Colors.grey,
            );
          } // add to cart here , use else
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey.shade500,
          foregroundColor: Colors.white
        ),
         label: Row(
          children: [
            Icon(Icons.trolley, size: 30,),

            Spacer(),

            Text('Add to Cart',
            style: TextStyle(
              fontSize: 16,
            ),
            )
          ],
         ))
        ),
      SizedBox(width: 10,),


        //buy now
        Expanded(child: 
        ElevatedButton.icon(onPressed: (){
          if(widget.stock == 0){
            SnackBar(content: Text('Sorry this is Out of Stock', style: TextStyle(
              color: Colors.white
            ),
            ),
            backgroundColor: Colors.grey,
            );
          } 
          // make buy now here , use else
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white
        ),
         label: Row(
          children: [

            Spacer(),

            Text('Buy Now',
            style: TextStyle(
              fontSize: 16,
            ),
            )
          ],
         ))
        )
          ],
        ),
      ),
    );
  }
}