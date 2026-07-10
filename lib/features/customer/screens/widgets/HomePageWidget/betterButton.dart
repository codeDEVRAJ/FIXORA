import 'package:flutter/material.dart';
class Betterbutton extends StatelessWidget {
  final double? w ;
  final String name;
  final double br;
  final Color backgroundColor;
  final Color foregroundColor;
  final double ele;
  final double pad;
  final double h;
  final Color? iconColor;
  final double fs;
  final VoidCallback onPressed;
  final IconData? iconData;
  final double extPad;
  const Betterbutton ({super.key,required this.extPad,required this.fs, this.iconColor = Colors.white , this.iconData,required this.onPressed, required this.h ,required this.pad  , required this.ele ,required this.br, required this.name , required this.backgroundColor , required this.foregroundColor ,  this.w});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.all(
        extPad
      ),
      child: SizedBox(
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if(iconData != null) ...[
                Icon( iconData , size: width*0.04,color: iconColor,),
                SizedBox(width: width*0.02,) ,
                ],
                Expanded(
                  child: Text(name ,overflow:TextOverflow.ellipsis,maxLines:2,textAlign: TextAlign.center,softWrap: true, style: TextStyle(
                    fontSize: fs,
                    fontWeight: FontWeight.bold
                  ),),
                ),
              ],
            )),
      ),
    );
  }
}
