import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class Accountdetailscontainer extends StatelessWidget {
  final String? name;
  final String cardname;
  final IconData iconData;
  final VoidCallback onPressed;

  const Accountdetailscontainer({super.key, required this.onPressed , required this.name , required this.iconData , required this.cardname});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.all(width*0.02),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding:  EdgeInsets.all(width*0.02),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppPallete.lightBlue.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(width*0.03),
                  ),
                  child: Padding(
                    padding:  EdgeInsets.all(width*0.02),
                    child: Icon(iconData, size: width*0.06,color: AppPallete.royalBlue,),
                  ),
                ),
              ) ,
              SizedBox(width: width*0.02,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text(cardname , style: TextStyle(color: AppPallete.textHint , fontWeight: FontWeight.w500 , fontSize: width*0.03),) ,
                SizedBox(width: width*0.01,) ,
                Text(name! , style: TextStyle(color: AppPallete.black , fontSize: width*0.04, fontWeight: FontWeight.bold),)

              ],),
              Spacer(),
              IconButton(onPressed : onPressed ,icon : Icon(CupertinoIcons.forward, size: width*0.06,color: AppPallete.black,))
            ],
          ),
          Divider(
            color: AppPallete.black.withOpacity(0.3),
            thickness: width*0.004,
            indent: width*0.02,
            endIndent: width*0.02,
          )
        ],
      ),

    );
  }
}
