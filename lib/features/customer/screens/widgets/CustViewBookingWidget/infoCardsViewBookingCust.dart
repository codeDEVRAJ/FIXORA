import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
class Infocardsviewbookingcust extends StatelessWidget {
  final String name;
  final IconData iconData;
  final String answer;
  const Infocardsviewbookingcust({super.key , required this.iconData , required this.name ,required this.answer});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width*0.45,
      child: Card(
        elevation: width*0.03,
        shadowColor: AppPallete.offWhite,
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(width*0.03)),
        color: AppPallete.white,
        child: Padding(
          padding:  EdgeInsets.all(width*0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(color: AppPallete.deepPurple.withOpacity(0.1) ,
                borderRadius: BorderRadiusGeometry.circular(width*0.06)
                ),
                child: Padding(
                  padding:  EdgeInsets.all(width*0.03),
                  child: Icon(iconData, size: width*0.04 , color: AppPallete.deepPurple,),
                ),
              ) ,
              SizedBox(height: width*0.02,)  ,
              Text(name , style: TextStyle(color: AppPallete.gray , fontSize: width*0.03 , fontWeight: FontWeight.w500),) ,
              SizedBox(height: width*0.03,) ,
              Text(answer , style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.bold ,fontSize: width*0.04),)
            ],
          ),
        ),
      ),
    );
  }
}
