import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class Preferncescontainer extends StatelessWidget {
  final String name;
  final IconData iconData;
  final VoidCallback onPressed;
  const Preferncescontainer({super.key, required this.iconData , required this.onPressed , required this.name});

  @override
  Widget build(BuildContext context) {
    double width= MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.all(width*0.02),
      child: Container(
        decoration: BoxDecoration(
          color: AppPallete.accent.withOpacity(0.3) ,
          borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
        ),
        child: Padding(
          padding:  EdgeInsets.all(width*0.02),
          child: Row(
            children: [
              Container(
                    decoration: BoxDecoration(
                      color: AppPallete.white,
                      borderRadius: BorderRadiusGeometry.circular(width*0.01)
                    ),

                    child: Padding(
                      padding:  EdgeInsets.all(width*0.01),
                      child: Icon(iconData, size: width*0.05,color: AppPallete.black,),
                    )),
              SizedBox(width: width*0.02,),
              Text(name,style: TextStyle(color: AppPallete.black , fontSize: width*0.04 , fontWeight: FontWeight.bold ),) ,
              Spacer(),
              IconButton(onPressed: onPressed, icon: Icon( CupertinoIcons.forward ,size: width*0.03,color: AppPallete.black, ))
            ],
          ),
        ),
      ),
    );
  }
}
