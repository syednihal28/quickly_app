import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.grey.shade800,
        title: Text('Profile'),
      ),
      body: SingleChildScrollView(
    child: Column(
      children: [
        Container(
          margin: EdgeInsets.all(15),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.shade400, width: 2
            ),
            borderRadius: BorderRadius.circular(20),
            // profile view bg
            color: Colors.grey.shade100
          ),
          child: Row(
        children: [
          Icon(Icons.person_2_rounded, size: 50, color: Colors.grey,
          ),
          Container(
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: Text('User Name', style: TextStyle(
                    color: Colors.grey.shade900, fontSize: 16
                  ), ),
                ),

                

                Text('abcd@gmail.com', style: TextStyle(
                  color: Colors.grey.shade800, fontSize: 14
                ), ),
              ],
            ),
          ),
        Spacer(),
        Icon(Icons.edit, color: Colors.grey.shade900,)
          // profile end
        ],
          ),
        ),
        Container(
          margin: EdgeInsets.all(15),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.grey.shade400, width: 2
            ),
          ),
          child: Column(
            children: [
              // first container
              Container(
                margin: EdgeInsets.all(10),
                child: Text('Your Information', style: TextStyle(
                  fontSize: 17, color: Colors.grey.shade800, fontWeight: FontWeight.bold
                ),),
              ),


              Settings(seticon: Icons.trolley, setname: 'Cart'),
              Settings(seticon: Icons.attach_money, setname: 'Your Refunds'),
              Settings(seticon: Icons.money_sharp, setname: 'Quickly Cash'),
              Settings(seticon: Icons.wallet_giftcard, setname: 'Rewards'),
              Settings(seticon: Icons.delete, setname: 'Delete Account')
            ],
          ),
        ),

        // our information
        Container(
          margin: EdgeInsets.all(15),
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.grey.shade400, width: 2
            ),
          ),
          child: Column(
            children: [
              // first container
              Container(
                margin: EdgeInsets.all(10),
                child: Text('About Us', style: TextStyle(
                  fontSize: 17, color: Colors.grey.shade800, fontWeight: FontWeight.bold
                ),),
              ),


              Settings(seticon: Icons.reviews, setname: 'Write a Review'),
              Settings(seticon: Icons.help, setname: 'Need Help'),

            ],
          ),
        ),

        InkWell(
          onTap: (){
            SnackBar(content: Text('Logout Done', style: TextStyle(
              fontSize: 16, color: Colors.white
            ),),
            backgroundColor: Colors.blue,
            );
          },
          child: Container(
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text('Logout', style: TextStyle(
                      color: Colors.white, fontSize: 16
                    ),),
                  ),
                ),
        )
        // main end here
      ],
    ),
      ),
    );
  }
}




// setings view

class Settings extends StatelessWidget {

  String setname;
  IconData seticon;

  Settings({super.key,
  required this.seticon,
  required this.setname
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
      },
      child: Container(
        margin: EdgeInsets.all(10),
        child: Row(
          children: [
            Icon(seticon, size: 32,),
      
            Spacer(),
      
            Text(setname, style: TextStyle(
              fontSize: 16.5, color: Colors.grey.shade900
            ),),

            Spacer()
          ],
        ),
      ),
    );
  }
}