import 'package:fixora/features/customer/screens/widgets/CustBookingPagewidgets/pricedistribution.dart';
import 'package:fixora/features/customer/screens/widgets/CustViewBookingWidget/AcceptedorNotCard.dart';
import 'package:fixora/features/customer/screens/widgets/CustViewBookingWidget/ProviderIdCard.dart';
import 'package:fixora/features/customer/screens/widgets/CustViewBookingWidget/bookingTimeLine.dart';
import 'package:fixora/features/customer/screens/widgets/CustViewBookingWidget/infoCardsViewBookingCust.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
class Custviewbookingpage extends StatelessWidget {
  const Custviewbookingpage({super.key});

  @override
  Widget build(BuildContext context) {
    double  width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
            onTap: (){
              Get.back();
            },
            child: Icon(CupertinoIcons.back , size: width*0.05,color: AppPallete.black)),
        title: Column(
          children: [
            Text("Booking #hs-21" , style: GoogleFonts.sora(color: AppPallete.black , fontSize: width*0.03 , fontWeight: FontWeight.bold ),) ,
            SizedBox(height: width*0.02,) ,
            Text("ACCEPTED * FULL HOUSE PAINTING" ,style: TextStyle(color: AppPallete.gray, fontWeight: FontWeight.w500 , fontSize: width*0.02),) ,

          ],
        ),
        elevation: width*0.02,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(width*0.03),
          child: Column(
            children: [
          
          SizedBox(height: width*0.03,),
              Acceptedornotcard(id: "abdcf",
                  time: "12:00 PM",
                  date: "12/04/12002",
                  serv_title: "Full House Cleaning",
                  accepted_or_not: "Accepted") ,
              
              SizedBox(height: width*0.02,) , 
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("SERVICE PROVIDER" , style: GoogleFonts.poppins(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.bold),)  ,
                  SizedBox(height: width*0.03,) ,
                  Provideridcard()

                ],
              ),
              SizedBox(height: width*0.03,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text("SERVICE LOCATION" , style: GoogleFonts.poppins(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.bold),)  ,
                  SizedBox(height: width*0.02,) ,
                  SizedBox(
                    child: Card(
                      elevation: width*0.02,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(width*0.03)),
                      shadowColor: AppPallete.offWhite,
                      color: AppPallete.white,
                      child:
                          Padding(
                            padding:  EdgeInsets.all(width*0.04),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                               Container(
                                 decoration: BoxDecoration(
                                   color: AppPallete.royalBlue.withOpacity(0.3) ,
                                   borderRadius: BorderRadiusGeometry.circular(width*0.02)
                                 ),
                                 child: Padding(
                                   padding:  EdgeInsets.all(width*0.03),
                                   child: Icon(Icons.location_on_outlined , size: width*0.08, color: AppPallete.royalBlue ,),
                                 ),
                               ) ,
                                SizedBox(width: width*0.03,) ,
                                Column(crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("ABC Building DEF CHowk" ,softWrap: true , overflow: TextOverflow.ellipsis ,maxLines: 2,style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: width*0.04),) ,
                                    SizedBox(height: width*0.03,) ,
                                    Betterbutton(extPad: 0,
                                        fs: width*0.04,
                                        onPressed: (){},
                                        h:width*0.1,
                                        w: width*0.3,
                                        pad: width*0.02,
                                        ele: width*0.03,
                                        br: width*0.03,
                                        iconData: Icons.navigation_outlined,
                                        iconColor: AppPallete.deepOrange,
                                        name: "Navigate",
                                        backgroundColor: AppPallete.white,
                                        foregroundColor: AppPallete.deepPurple)
                                  ],
                                )
                              ],
                            ),
                          )
                    ),
                  ),

                  SizedBox(height: width*0.02,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Infocardsviewbookingcust(iconData: Icons.group_outlined,
                          name: "TEAM SIZE",
                          answer: "1 Professional"),
                      Infocardsviewbookingcust(iconData: Icons.access_time_outlined,
                          name: "EST DURATION",
                          answer: "5 - 6 Hours"),
                    ],
                  )

              ],) ,
              SizedBox(height: width*0.03,) ,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("PRICE BREAKDOWN" , style: GoogleFonts.poppins(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.bold),)  ,
                  SizedBox(height: width*0.03,) ,
                  Card(
                    elevation: width*0.03,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(width*0.03)  ,
                    ),
                    color: AppPallete.white,
                    shadowColor: AppPallete.offWhite,
                    child: Padding(
                      padding:  EdgeInsets.all(width*0.02),
                      child: Column(
                        children: [
                          Pricedistribution(name: "Base Service Price", price: "1200") ,
                          SizedBox(height: width*0.01,) ,
                          Pricedistribution(name: "Material", price: "00"),
                          SizedBox(height: width*0.01,) ,
                          Pricedistribution(name: "GST", price: "00"),
                          Divider(thickness: width*0.002 , color: AppPallete.gray , endIndent: width*0.001 ,indent: width*0.001,),
                          Padding(
                            padding:  EdgeInsets.all(width*0.03),
                            child: Row(
                              children: [
                                Text("Total Amount" ,style: TextStyle(color: AppPallete.cyanAccent , fontSize: width*0.04 , fontWeight: FontWeight.bold),),
                                Spacer() ,
                                Icon(Icons.currency_rupee , size: width*0.05 ,color: AppPallete.cyan ,) ,
                                Text("1200" ,style: GoogleFonts.sora(color: AppPallete.cyan , fontWeight: FontWeight.bold , fontSize: width*0.05),)
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ) ,
                ],
              ) ,
              SizedBox(height: width*0.03,) ,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("PROVIDER NOTES" , style: GoogleFonts.poppins(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.bold),)  ,
                  SizedBox(height: width*0.03,) ,
                  Card(
                    elevation: width*0.03,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(width*0.04)),
                    shadowColor: AppPallete.offWhite,
                    color: AppPallete.white,
                    child: Padding(
                      padding:  EdgeInsets.all(width*0.05),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppPallete.offWhite ,
                          borderRadius: BorderRadiusGeometry.circular(width*0.03)
                        ),
                        child: Padding(
                          padding:  EdgeInsets.all(width*0.03),
                          child: Column(
                            children: [
                              Row(children: [
                                Icon(Icons.attachment , size: width*0.04 ,color: AppPallete.gray ) ,
                                SizedBox(width: width*0.03,) ,
                                Text("Provider Notes" ,style: TextStyle(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.w600),) ,
                              ],) ,
                              SizedBox(height: width*0.03,) ,
                              Text("surface preparation started. using weather-proof asian paints royal series as requested will need access to balcony by 11 AM" ,softWrap: true,overflow: TextOverflow.ellipsis ,maxLines: 4,style: TextStyle(color: AppPallete.textHint , fontWeight: FontWeight.w500 , fontSize: width*0.03),)
                            ],
                          ),
                        ),
                      ),
                    ),
                  )

                ],
              )  ,
              SizedBox(height  : width*0.03),
             Column(
               crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("BOOKING TIMELINE" , style: GoogleFonts.poppins(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.bold),)  ,
                SizedBox(height: width*0.03,) ,
                Container(
                  decoration: BoxDecoration(
                    color: AppPallete.white ,
                    borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
                    boxShadow: [BoxShadow(
                      color: AppPallete.offWhite,
                      blurRadius: width*0.03,
                      blurStyle: BlurStyle.outer
                    )]
                  ),

                  child: Column(
                    children: [

                    ],
                  ),
                )
              ],
             )
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(child: Container(
        height: width*0.2,
        decoration: BoxDecoration(
        color: AppPallete.white ,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(width*0.03) , topRight: Radius.circular(width*0.03)) ,
      ),
      child: Padding(padding: EdgeInsets.all(width*0.04) , child: Row(
        children: [
          Expanded(
            child: Betterbutton(extPad: 0,
                fs: width*0.04,
                onPressed: (){},
                h: width*0.15,
                w: width*0.45,
                pad: width*0.04,
                ele: width*0.04,
                br: width*0.02,
                iconData: Icons.cancel_outlined,
                iconColor: AppPallete.darkRed,
                name: "Cancel", backgroundColor: AppPallete.white,
                foregroundColor: AppPallete.darkRed),
          ),
          SizedBox(width: width*0.02,),
          Expanded(child: Betterbutton(extPad: 0,
              fs: width*0.04,
              onPressed: (){},
              h: width*0.15,
              pad: width*0.03,
              ele: width*0.03,
              br: width*0.02,
              w: width*0.45,
              iconColor: AppPallete.gray,
              iconData: Icons.share_outlined,
              name: "Share", backgroundColor: AppPallete.white,
              foregroundColor: AppPallete.gray))
        ],

      ),),
      )),
    );
  }
}
