
import 'package:chat_app/componant/custom_textfeild.dart';
import 'package:chat_app/themes/them_app.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController namecontroller=TextEditingController();
  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  TextEditingController confpasswordcontroller=TextEditingController();
var formkey=GlobalKey<FormState>();
  static const routeName='Login_screen';
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.white,
            child: Image.asset("assets/images/background_app.png",
              fit: BoxFit.fitWidth,
              width:MediaQuery.of(context).size.width,
            ),
          )
          ,
          Scaffold(
            appBar: AppBar(
              title: Text("Login ",
                  style: Apptheme.Lightmode.textTheme.bodyLarge),
            ),
            backgroundColor: Colors.transparent,
           body: Form(
             key:formkey ,
             child: SingleChildScrollView(
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.stretch,

                 children: [
                   SizedBox(
                     height: MediaQuery.of(context).size.height/4,
                   ),
                   Text("Welcome back!"),
                   SizedBox(
                     height: MediaQuery.of(context).size.height/12,
                   ),

                   CustomTextfield(labeltext: " email",
                     controller:emailcontroller ,
                     validator:(value) {
                       if(value==null||value.trim().isEmpty){
                         return"please enter your email";
                       }
                       final bool emailValid =
                       RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                           .hasMatch(value);
                       if(!emailValid){
                         return "please enter valid email";
                       }
                       return null;
                     } ,
                     textinput: TextInputType.emailAddress
                   ),
                   CustomTextfield(labeltext: " password",
                     controller: passwordcontroller,
                     validator:(value) {
                       if(value==null||value.trim().isEmpty){
                         return"please enter your password";
                       }
                       if(value.length <6 ){
                         return "password should be at least 6 charters";
                       }
                       return null;

                     } ,
                     textinput: TextInputType.phone,
                   ),
                   Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: InkWell(
                       onTap: (){},
                       child: Text("Forgot password?",
                         style: Apptheme.Lightmode.textTheme.bodySmall,),
                     ),
                   ),
                   Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(

              onPressed: (){
                Login();
          },
              child:Text("Log in")),
        ),
                   Padding(
                     padding: const EdgeInsets.all(10),
                     child: InkWell(
                       onTap: (){
                         Navigator.of(context).pushNamed("Register_screen");
                       },
                       child: Text("Or Create My Account",
                         style: Apptheme.Lightmode.textTheme.bodySmall,),
                     ),
                   ),

                 ],
               ),
             ),
           ),
          ),
        ],
      ),
    );
  }

  void Login() async{
    if(formkey.currentState?.validate()==true){
      try {
        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: emailcontroller.text,
            password: passwordcontroller.text
        );
        print(credential.user?.uid??"");
      } on FirebaseAuthException catch (e) {
        if (e.code == 'invalid-credential') {
          print('email or password are not correct');
        }
      }  catch(e){
        
      }

    }
  }
}
