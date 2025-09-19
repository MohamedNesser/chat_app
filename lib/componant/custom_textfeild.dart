import 'package:chat_app/themes/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
 typedef myvalidtoer=String? Function(String?);
class CustomTextfield extends StatelessWidget {
String labeltext;
myvalidtoer validator;
TextInputType textinput;
TextEditingController controller;
CustomTextfield({required this.labeltext,
  required this.validator,this.textinput=TextInputType.name,
required this.controller});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(

        decoration: InputDecoration(
            labelStyle: TextStyle(
              color: Colors.black
            ),

          labelText: labeltext,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: AppColor.primarycolor,
              width: 4
            )
          ),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: AppColor.primarycolor,
                  width: 4
              )
          ),
          errorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: AppColor.errorcolor,
                  width: 4
              )
          ),
        ),
        validator:validator ,
        keyboardType: textinput,
        controller:controller ,

      ),
    );
  }
}
