
import 'package:chat_app/componant/custom_textfeild.dart';
import 'package:chat_app/componant/dialog_loading/dialog_loading.dart';
import 'package:chat_app/themes/them_app.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  static const routeName='Register_screen';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController namecontroller=TextEditingController();

  TextEditingController emailcontroller=TextEditingController();

  TextEditingController passwordcontroller=TextEditingController();

  TextEditingController confpasswordcontroller=TextEditingController();

var formkey=GlobalKey<FormState>();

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
              title: Text("create account",style: Apptheme.Lightmode.textTheme.bodyLarge),
            ),
            backgroundColor: Colors.transparent,
           body: Form(
             key:formkey ,
             child: SingleChildScrollView(
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.stretch,

                 children: [
                   SizedBox(
                     height: MediaQuery.of(context).size.height/3,
                   ),
                   CustomTextfield(labeltext: "User Name",
                   controller:namecontroller ,
                     validator:(value) {
                      if(value==null||value.trim().isEmpty){
                        return"please enter your name";
                      }
                      return null;
                     } ,
                   ),
                   CustomTextfield(labeltext: "User email",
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
                   CustomTextfield(labeltext: "User password",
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
                   CustomTextfield(labeltext: "confirm password",
                     controller: confpasswordcontroller,
                     validator:(value) {
                       if(value==null||value.trim().isEmpty){
                         return"please enter your confirm password";
                       }
                       if(value !=passwordcontroller.text){
                         return "confirm password must = password";
                       }
                       return null;

                     } ,
                     textinput: TextInputType.number,
                   ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(

              onPressed: (){
            regaster();
          },
              child:Text("Create Account")),
        )

                 ],
               ),
             ),
           ),
          ),
        ],
      ),
    );
  }

  void regaster()async {
    if(formkey.currentState?.validate()==true){
      //show loading
      DialogLading.showloading(
          context: context,
          message: "Loading...");
      try {
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailcontroller.text,
          password: passwordcontroller.text,
        );
        //show loading
        DialogLading.hideloading(
            context: context,
            );
        //show message
        DialogLading.ShowMessageloading(
            context: context,
            message: "Success reguster");
        print(credential.user?.uid??"");
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          DialogLading.hideloading(
              context: context,
              );
          //show message
          DialogLading.ShowMessageloading(
              context: context,
              message: "The password provided is too weak.");
          print('The password provided is too weak.');
        } else if (e.code == 'email-already-in-use') {
          DialogLading.hideloading(
              context: context,
              );
          //show message
          DialogLading.ShowMessageloading(
              context: context,
              message: "The account already exists for that email.");
          print('The account already exists for that email.');
        }
      } catch (e) {

        print(e);
      }
    }
  }
}
