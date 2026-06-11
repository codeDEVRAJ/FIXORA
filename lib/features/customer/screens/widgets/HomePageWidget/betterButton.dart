import 'package:flutter/material.dart';
class Betterbutton extends StatelessWidget {
  final double w ;
  final String name;
  final double br;
  final Color backgroundColor;
  final Color foregroundColor;
  final double ele;
  final double pad;
  final double h;
  final double fs;
  final VoidCallback onPressed;
  const Betterbutton ({super.key,required this.fs,required this.onPressed, required this.h ,required this.pad  , required this.ele ,required this.br, required this.name , required this.backgroundColor , required this.foregroundColor , required this.w});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      width:  w,
      height: h,
      child: ElevatedButton(onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(br),
            ) ,
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
            elevation: ele ,
            padding: EdgeInsets.all(pad)
          ),
          child: Text(name , style: TextStyle(
            fontSize: fs,
            fontWeight: FontWeight.bold
          ),)),
    );
  }
}
