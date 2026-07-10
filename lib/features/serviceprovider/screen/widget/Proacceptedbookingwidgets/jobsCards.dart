import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
class Jobscards extends StatelessWidget {
  final String Time;
  final String Title;
  final String cust_name;
  final String cust_photourl;
  final String cust_phone;
  final String cust_add;
  final String price;
  const Jobscards({super.key , required this.cust_name , required this.cust_photourl, required this.price , required this.Title , required this.cust_add , required this.cust_phone , required this.Time});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return  Card(
              elevation: width*0.02,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(width*0.02) ,
              ),
              shadowColor: AppPallete.gray,
              color: AppPallete.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text(Time ,overflow: TextOverflow.ellipsis , softWrap: true,maxLines: 1, style: TextStyle(color: AppPallete.gray , fontSize: width*0.03 , fontWeight: FontWeight.w600),) ,
                          SizedBox(height: width*0.01,) , 
                          Text(Title ,overflow: TextOverflow.ellipsis , softWrap: true,maxLines: 2, style: GoogleFonts.poppins(fontWeight: FontWeight.bold , fontSize: width*0.03 , color : AppPallete.black),) ,
                        ],
                      ) , 
                      Spacer() ,
                      TextButton(onPressed: (){},
                          child: Row(
                            children: [
                              Icon(Icons.rocket_launch , size: width*0.03 ,color: AppPallete.gray,) , 
                              Text("En Route" ,overflow: TextOverflow.ellipsis , softWrap: true,maxLines: 1,style: TextStyle(color: AppPallete.gray , fontSize: width*0.02 , fontWeight: FontWeight.w500),)
                            ],
                          ))
                    ],
                  ) ,
                  SizedBox(height: width*0.01,) ,
                  Divider(thickness: width*0.001 ,color: AppPallete.gray,indent: width*0.01 , endIndent: width*0.01,) ,
                  SizedBox(height: width*0.02,) ,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: width*0.06,
                        backgroundImage: NetworkImage(cust_photourl),
                      ) ,

                          Text(cust_name  , overflow: TextOverflow.ellipsis , softWrap: true,maxLines: 2, style: GoogleFonts.sora(fontWeight: FontWeight.bold , fontSize: width*0.03 , color: AppPallete.black),) ,
                         Spacer() ,
                      Container(
                        decoration: BoxDecoration(
                          color: AppPallete.lightGreen.withOpacity(0.2) ,
                          borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
                        ),
                        child: Text("+91 ${cust_phone} ", overflow: TextOverflow.ellipsis , softWrap: true,maxLines: 2, style: GoogleFonts.poppins(fontSize: width*0.03 , fontWeight: FontWeight.w600 , color: AppPallete.lightGreen),),
                      )

                    ],
                  ),
                  SizedBox(height: width*0.01,) ,
                  Divider(thickness: width*0.001 ,color: AppPallete.gray ,indent: width*0.01 , endIndent: width*0.01,) ,
                  SizedBox(height: width*0.02,)  ,

                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.location_on_outlined ,size: width*0.03,color: AppPallete.gray,) ,
                          SizedBox(width:width*0.01,) ,
                          Text(cust_add,overflow: TextOverflow.ellipsis , softWrap: true,maxLines: 2, style: TextStyle(color: AppPallete.gray , fontWeight: FontWeight.w600 , fontSize: width*0.04),)

                        ],
                      ) ,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.groups ,size: width*0.03,color: AppPallete.gray,) ,
                          SizedBox(width:width*0.01,) ,
                          Text("Team : 1 Pro", style: TextStyle(color: AppPallete.gray , fontWeight: FontWeight.w600 , fontSize: width*0.04),)

                        ],
                      )  ,

                      SizedBox(height: width*0.03,) ,
                      Padding(padding: EdgeInsets.symmetric(horizontal: width*0.03) ,
                      child: Row(
                        children: [
                          Text("Total Payout" ,style: TextStyle(color: AppPallete.gray , fontSize: width*0.03 , fontWeight: FontWeight.bold),) ,
                          Spacer() ,
                          Text("₹ ${price}"  , style: GoogleFonts.sora(color: AppPallete.royalBlue.withOpacity(0.4) ,fontWeight: FontWeight.bold , fontSize: width*0.04),) ,

                        ],
                      ),
                      ) ,
                      SizedBox(height: width*0.03,) ,
                      Row(
                        children: [
                          Expanded(
                            child: Betterbutton(extPad: width*0.03, fs: width*0.03, onPressed: (){},
                                h: width*0.15,
                                pad: width*0.03,
                                ele: width*0.03,
                                br: width*0.03,
                                name: "Navigate",
                              w: width*0.4,
                                backgroundColor: AppPallete.skyBlue,
                                foregroundColor: AppPallete.white ,
                              iconColor: AppPallete.white,
                              iconData: Icons.rocket_launch,
                            ),
                          ) ,
                          SizedBox(width: width*0.01,) ,
                          Expanded(
                            child: Betterbutton(extPad: width*0.03,
                                fs: width*0.03,
                                onPressed: (){},
                                h: width*0.15,
                                pad: width*0.03,
                                ele: width*0.03,
                                br: width*0.03,
                                name: "Done",
                                w: width*0.4,
                                backgroundColor: AppPallete.lightGreen.withOpacity(0.6),
                                foregroundColor: AppPallete.black ,
                              iconData: Icons.done_outline_sharp,
                              iconColor: AppPallete.black,
                            ),
                          )
                        ],
                      )

                    ],
                  )
                  
                ],
              ),
            );
  }
}
