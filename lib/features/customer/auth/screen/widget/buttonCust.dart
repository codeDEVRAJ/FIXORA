import 'package:flutter/material.dart';
class ButtonCust extends StatelessWidget {
  final VoidCallback onPressed;
  final String name;
  final Color buttonColor;
  final Color backgroundColor;
  final IconData? iconData;
  final Color? iconColor;
   ButtonCust({super.key ,  required this.onPressed  , required this.name ,required this.buttonColor , required this.backgroundColor,
     this.iconData,  this.iconColor});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      height: width*0.12,
      child: ElevatedButton(onPressed: onPressed,
          style: ElevatedButton.styleFrom(

            shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(width*0.02) ,
          ),
          backgroundColor: backgroundColor,
            foregroundColor: buttonColor ,
          ),
          child: Row(
            children: [
              Icon(iconData , size: width*0.04 ,color: iconColor,),
              Expanded(child: Text(name ,maxLines : 1 , textAlign : TextAlign.center , overflow : TextOverflow.ellipsis ,style: TextStyle(fontSize: width*0.04 , fontWeight: FontWeight.bold),)),
            ],
          )),
    );
  }
}
