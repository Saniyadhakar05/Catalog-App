
import 'package:flutter/material.dart';
import 'package:flutter_app/pages/home_page.dart';
import 'package:flutter_app/utiles/routes.dart';


import 'package:google_fonts/google_fonts.dart';


class LoginPage extends StatefulWidget{
 

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name="";
  bool changebutton= false;
  final _formKey = GlobalKey<FormState>();
  // ignore: avoid_types_as_parameter_names, non_constant_identifier_names
  moveToHome(BuildContext) async{
    if(_formKey.currentState!.validate()) {
          setState(() {
            changebutton =true;
          });
          await Future.delayed(Duration(seconds: 2));
          // ignore: use_build_context_synchronously
          await Navigator.pushNamed(context, Myroutes.homeroute);
          
          Navigator.pushReplacement(context,
          MaterialPageRoute(
          builder: (context) => const HomePage(),
          ),
          );

          setState(() {
            changebutton =false;
          });
         }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   leading: Column(
      //   children: [ 
      //    Image.asset("assets/images/logo.jpg", height: 50, width: 50,),
      //   ] ,
        
      // ),
      //   centerTitle: true,
      //   title: Text("Login page") ,
      //   // backgroundColor: Colors.blueGrey,
      //   // foregroundColor: Colors.white, 
      // ), 
      body: 
      Container(
        width: double.infinity,
    height: double.infinity,
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
        Color(0xFF607D8B),
        Color(0xFFCFD8DC),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
        child: Center( child :SingleChildScrollView(
          // child:Padding(padding: EdgeInsetsGeometry.all(20),
           child:Form(
            key: _formKey,
           child: Column(
        children: [ SizedBox(
            height: 20.0,
          ),
          Text("Hello Welcome $name",style: GoogleFonts.acme(), textScaler: TextScaler.linear(1.7),),
          SizedBox(
            height: 20.0,
          ),
        Padding(padding: const EdgeInsetsDirectional.symmetric(vertical: 30, horizontal: 25),
          child: Column(
            children:[
               TextFormField(
            decoration: InputDecoration(
              hintText:'Enter your username',
              labelText: 'Username',
            ),
              
              validator: (value) {
                if(value!.isEmpty){
                 return("Please fill the Username First");
                }
                return null;
              },
              onChanged:(value){
               name= value;
               setState(() {});
              },
          ),
          TextFormField( obscureText: true,
            decoration: InputDecoration(
              hintText:'Enter your password',
              labelText: 'Password', 
            ),
              validator: (value) {
                if(value!.isEmpty){
                 return("Password cannot be Empty");
                }
                else if(value.length<6){
                   return ("Password length should be greater than 5 letters.");
                }
                return null;
               
              },
          ),
          
          SizedBox(
            height: 40.0,
          ),
          InkWell(
             onTap: () =>moveToHome(context),
            child: AnimatedContainer(
              duration: Duration(seconds: 1),
            height: 50,
            width: changebutton?50:100,
            
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(changebutton?100:8),
              color: Colors.blueGrey,
            ),   
            alignment: Alignment.center,
            child: changebutton?Icon(Icons.done,color: Colors.white,):Text('Login',
            style: TextStyle(fontSize: 20,color: Colors.white, ),
            ),
            
          ),
          ),
          // ElevatedButton(
            
          //   child: Text('Login', style: TextStyle(fontSize: 20, color:Colors.black ), ),
          //   onPressed:() {
          //     Navigator.pushNamed(context, Myroutes.homeroute);
          // },
          // )
            ],
          ),
        ),
        ],  
            ),
          ), 
        // ),
        ),
        ),
      ),
    );
    
  }
}