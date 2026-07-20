import 'package:fixora/features/customer/auth/screen/widget/buttonCust.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
class TopratedproCustHome extends StatelessWidget {
  final String name ;
  final String work;
  final String description;
  final String photoUrl;
  final String price ;
  final VoidCallback onPressed;
  const TopratedproCustHome({super.key , required this.onPressed , required this.price , required this.name , required this.description , required this.photoUrl  , required this.work });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width*0.7,
      child: Card(
        elevation: width*0.03,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(width*0.03) , 
        ),
        color: AppPallete.white,
        shadowColor: AppPallete.black.withOpacity(0.3),
        child: Padding(
          padding:  EdgeInsets.all(width*0.02),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: width*0.05,
                    backgroundColor: AppPallete.white,
                    backgroundImage: NetworkImage(photoUrl),
                  ),
                  SizedBox(width: width*0.02,) ,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, overflow:TextOverflow.ellipsis , maxLines: 1 ,style: TextStyle(color: AppPallete.black , fontSize: width*0.04 , fontWeight: FontWeight.bold),) ,
                      SizedBox(height: width*0.01,) ,
                      Container(
                        decoration: BoxDecoration(
                          color: AppPallete.black.withOpacity(0.1) ,
                          borderRadius: BorderRadius.circular(width*0.02)
                        ),
                        child: Padding(
                          padding:  EdgeInsets.all(width*0.01),
                          child: Text(work ,maxLines: 2,softWrap: true, overflow:TextOverflow.ellipsis , style: TextStyle(color: AppPallete.black.withOpacity(0.8), fontWeight: FontWeight.w600 , fontSize: width*0.025),),
                        ),
                      )
                    ],
                  ),

                  Spacer() ,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.currency_rupee_outlined , size: width*0.05,color: AppPallete.black,),
                      SizedBox(width: width*0.01,),
                      Text(price , softWrap: true,overflow: TextOverflow.ellipsis ,maxLines: 1,style: TextStyle(color: AppPallete.cyan , fontSize: width*0.04 , fontWeight: FontWeight.bold),),
                    ],
                  )

                ],
              ) ,
              SizedBox(height: width*0.03,) ,
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: Text('"${description}"', maxLines: 2, overflow:TextOverflow.ellipsis ,style: TextStyle(color: AppPallete.textHint , fontWeight: FontWeight.w500 , fontSize: width*0.03),)) ,
                  SizedBox(width: width*0.02,) ,
                  Betterbutton(pad: width*0.02,
                      extPad:width*0.02,
                      onPressed: onPressed,
                      ele: width*0.02,
                      br: width*0.05,
                      name: "Book",
                      backgroundColor: AppPallete.black,
                      foregroundColor: AppPallete.white,
                      w: width*0.2 ,
                    h: width*0.1,
                    fs : width*0.03
                  )

                ],
              )
            ],
          ),
        ),
      ),
      

    );
  }
}
