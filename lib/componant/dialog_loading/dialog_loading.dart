
import 'package:flutter/material.dart';

class DialogLading{

  static void showloading({required BuildContext context, String message=""}){
    showDialog(
      barrierDismissible: false,
        context: context,
        builder: (context){
          return AlertDialog(
            content: Row(
              children: [
                CircularProgressIndicator(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(message),
                )
              ],
            ),
          );
        });
  }
  static void hideloading({required BuildContext context}){
    Navigator.pop(context);
  }

   static void ShowMessageloading({
     required BuildContext context,
     required String message,
     String? postactionName,
     Function? postAction,
     String? nagactionName,
     Function? nagAction
   }){
    List<Widget>actions=[];
    if(postactionName != null){
      actions.add(TextButton(
          onPressed: (){
           Navigator.pop(context);
           postAction?.call();
           },
          child: Text(postactionName) ));
    }
    if(nagactionName != null){
      actions.add(TextButton(
          onPressed: (){
            Navigator.pop(context);
            nagAction?.call();
          },
          child: Text(nagactionName) ));
    }
      showDialog(
          context: context,
          builder: (context){
            return AlertDialog(
              content: Text(message),
              actions: actions,

            );
          });

   }
  }