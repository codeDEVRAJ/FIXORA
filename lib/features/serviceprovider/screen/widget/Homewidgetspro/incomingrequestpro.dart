import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
class Incomingrequestpro extends StatelessWidget {
  final String name ;
  final String address;
  final String reqServ;
  final String totalRs;
  final String photoUrl;
  final String date;
  final String time;
  final VoidCallback onPressed1;
  final VoidCallback onPressed2;
  const Incomingrequestpro({super.key , required this.onPressed1 , required this.onPressed2,required this.date , required this.time ,required this.photoUrl, required this.name , required this.address , required this.reqServ,required this.totalRs});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width*0.8,
      child: Padding(
        padding:  EdgeInsets.all(width*0.02),
        child: Card(
          elevation: width*0.03,
          shadowColor: AppPallete.black.withOpacity(0.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(width*0.02)
          ),
          child: Padding(
            padding:  EdgeInsets.all(width*0.03),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppPallete.green.withOpacity(0.8) ,
                          width: width*0.008
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(width*0.06)) ,
                      ),
                      child: CircleAvatar(
                        radius: width*0.05,
                        backgroundImage: NetworkImage(photoUrl),
                      ),
                    ),
                    Padding(
                      padding:  EdgeInsets.only(left: width*0.02),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name ,overflow : TextOverflow.ellipsis, style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: width*0.04),),

                      SizedBox(height: width*0.01,) ,
                      Text(address ,overflow : TextOverflow.ellipsis, style: TextStyle(color: AppPallete.textHint, fontSize: width*0.03 , fontWeight: FontWeight.w500),)
                        ],
                      ),
                    ),

                  ],
                ),
                SizedBox(height: width*0.03 ,) ,
                Container(
                  decoration: BoxDecoration(
                    color: AppPallete.offWhite.withOpacity(0.5) ,
                    borderRadius: BorderRadius.circular(width*0.02),
                  ),
                  child: Padding(
                    padding:  EdgeInsets.all(width*0.02),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("REQUESTED SERVICE",overflow : TextOverflow.ellipsis, style: TextStyle(color: AppPallete.textHint , fontWeight: FontWeight.w500, fontSize: width*0.03),) ,
                        SizedBox(height: width*0.02,),
                        Row(
                          children: [
                            Text(reqServ ,overflow : TextOverflow.ellipsis ,style: TextStyle(color: AppPallete.black , fontSize: width*0.04 ,fontWeight: FontWeight.bold),) ,
                            Spacer(),
                            Text("₹ ${totalRs}" ,overflow : TextOverflow.ellipsis, style: TextStyle(color: AppPallete.royalBlue, fontWeight: FontWeight.bold , fontSize: width*0.04),
                              )

                          ],
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: width*0.02,),
                Padding(
                  padding:  EdgeInsets.all(width*0.02),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Text("DATE" ,style: TextStyle(color: AppPallete.gray , fontSize: width*0.03 , fontWeight: FontWeight.bold), ) ,
                          Spacer() ,
                          Text("TIME" ,style: TextStyle(color: AppPallete.gray , fontWeight: FontWeight.bold , fontSize: width*0.03),) ,
                        ],
                      ),
                      SizedBox(height: width*0.02,) ,
                      Row(
                        children: [
                          Text(date, style: TextStyle(color: AppPallete.black , fontSize: width*0.04 , fontWeight: FontWeight.bold),) ,
                          Spacer(),
                          Text(time , style: TextStyle(color: AppPallete.black , fontSize:width*0.04 , fontWeight: FontWeight.bold ),)
                        ],
                      )
                    ],
                  ),
                ),SizedBox(height: width*0.03,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Betterbutton(fs: width*0.03,
                          extPad:width*0.02,
                          onPressed: onPressed1,
                          h:width*0.1,
                          pad: width*0.03,
                          ele: width*0.02,
                          br: width*0.03,
                          name: "Reject",
                          backgroundColor: AppPallete.white,
                          foregroundColor: AppPallete.coralRed
                       ),
                    ),

                    SizedBox(width: width*0.03),
                    Expanded(
                      child: Betterbutton(fs: width*0.03,
                        extPad:width*0.02,
                          onPressed: onPressed2,
                          h:width*0.1,
                          pad: width*0.00,
                          ele: width*0.02,
                          br: width*0.03,
                          name: "Accept",
                          backgroundColor: AppPallete.royalBlue,
                          foregroundColor: AppPallete.white,
                          ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
