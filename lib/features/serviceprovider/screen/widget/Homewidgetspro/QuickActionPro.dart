import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
class Quickactionpro extends StatelessWidget {
  final IconData iconData;
  final String name;
  final VoidCallback onPressed;
  const Quickactionpro({super.key , required this.onPressed,required this.iconData, required this.name});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.all(width*0.02),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppPallete.offWhite,
              borderRadius: BorderRadiusGeometry.circular(width*0.02),
              border: Border.all(color: AppPallete.textHint,width: width*0.002,),
            ),
            child: IconButton(onPressed: onPressed,
                icon: Icon(iconData ,size: width*0.05,color: AppPallete.darkBlue,)),
          ),
          SizedBox(height: width*0.02,) ,
          Text(name ,overflow: TextOverflow.ellipsis,softWrap: true,textAlign: TextAlign.center, style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.w600 , fontSize: width*0.03),)

        ],
      ),
    );

  }
}
