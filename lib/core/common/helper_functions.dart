



import 'package:flutter/material.dart';


navigate({required String route,required BuildContext context,bool replaced=false,Object? args})
{

  replaced==true?
  Navigator.pushReplacementNamed(context, route,arguments: args):
  Navigator.pushNamed(context, route,arguments: args);


}


buildSnackBarMessage({required String text,required BuildContext context,bool errorMessage=false})
{

  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Row(
      children:
      [
        Text(text,style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Colors.white
        ),),
      ],
    ),
  ),);

}

