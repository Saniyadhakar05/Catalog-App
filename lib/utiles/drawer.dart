import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context,) {
    return Drawer(
      child: Container(
        
          color:Colors.blueGrey,
        
        padding: EdgeInsets.zero,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
        
            padding: EdgeInsets.zero,
            margin: EdgeInsets.zero,
            child: UserAccountsDrawerHeader(
              margin:EdgeInsets.zero,
              
              accountName: Text("Saniya Dhakar"), 
              accountEmail:Text("saniyadhakar@gmail.com"),
              currentAccountPicture: CircleAvatar(
                 backgroundImage:NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0_7HLmumnShnhUb6ShGNti2VyUIVU7G2IRw&s") ,
              ),
              ),
              
              ),
              SizedBox(
                height: 20,
              ),
              ListTile(
                leading: Icon(CupertinoIcons.home),
                iconColor: Colors.white,
                title: Text("Home"),
                titleTextStyle: TextStyle(fontWeight:FontWeight.bold,color: Colors.white),
              ),
              ListTile(
                leading: Icon(CupertinoIcons.profile_circled),
                iconColor: Colors.white,
                title: Text("Profile"),
                titleTextStyle: TextStyle(fontWeight:FontWeight.bold,color: Colors.white),
              ),
              ListTile(
                leading: Icon(CupertinoIcons.mail_solid),
                iconColor: Colors.white,
                title: Text("Mail"),
                titleTextStyle: TextStyle(fontWeight:FontWeight.bold,color: Colors.white
                ),
              ),
        ],
        
      ),
      ),
    );
  }
}

