import 'package:fixora/features/customer/controller/CustBookingController.dart';
import 'package:fixora/features/customer/controller/CustNotificationController.dart';
import 'package:fixora/features/customer/model/CustNotificationModel.dart';
import 'package:fixora/features/customer/model/CustRejectedBookingModel.dart';
import 'package:fixora/features/customer/screens/widgets/CustBookingPagewidgets/pricedistribution.dart';
import 'package:fixora/features/customer/screens/widgets/CustViewBookingWidget/AcceptedorNotCard.dart';
import 'package:fixora/features/customer/screens/widgets/CustViewBookingWidget/ProviderIdCard.dart';
import 'package:fixora/features/customer/screens/widgets/CustViewBookingWidget/bookingTimeLine.dart';
import 'package:fixora/features/customer/screens/widgets/CustViewBookingWidget/infoCardsViewBookingCust.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/features/serviceprovider/controller/proBookingController.dart';
import 'package:fixora/features/serviceprovider/model/ProBookingAcceptModel.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
class Custviewbookingpage extends StatefulWidget{


  Custviewbookingpage({super.key});


  @override
  State<Custviewbookingpage> createState() => _CustviewbookingpageState();
}

class _CustviewbookingpageState extends State<Custviewbookingpage> {
  final bookingInfo = Get.arguments as Custnotificationmodel;
  final CustNotificationController custNotificationController = Get.find<CustNotificationController>();
  @override
  void initState() {
    super.initState();
    loadStatus();
  }

  String? bookingStatus;



  Future<void> loadStatus()async{
    bookingStatus  =await custNotificationController.checkStatus(bookingInfo);
    setState(() {});

  }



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
            Text("Booking #${bookingInfo.booking_acc_id}" , overflow: TextOverflow.ellipsis,maxLines: 1,softWrap: true, style: GoogleFonts.sora(color: AppPallete.black , fontSize: width*0.03 , fontWeight: FontWeight.bold ),) ,
            SizedBox(height: width*0.02,) ,
            Text("ACCEPTED * ${bookingInfo.services?['serv_title']}" ,style: TextStyle(color: AppPallete.gray, fontWeight: FontWeight.w500 , fontSize: width*0.02),) ,

          ],
        ),
        elevation: width*0.02,
      ),

      body: Obx(
          (){

            print("UI STATUS = ${custNotificationController.status.value}");
            if (custNotificationController.isStatusCheck.value) {
    return const Center(
    child: CircularProgressIndicator(),
    );
    }
       return SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.all(width*0.03),
            child: Column(
              children: [

            SizedBox(height: width*0.03,),
                Acceptedornotcard(id: bookingInfo.booking_acc_id,
                    time:  bookingInfo.serv_time,
                    date: bookingInfo.serv_date.toIso8601String().split('T')[0],
                    serv_title: bookingInfo.services?['serv_title'],
                    accepted_or_not: bookingInfo.is_accepted ? "Accepted"  : "Rejected") ,

                SizedBox(height: width*0.02,) ,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("SERVICE PROVIDER" , style: GoogleFonts.poppins(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.bold),)  ,
                    SizedBox(height: width*0.03,) ,
                    Provideridcard(
                      name : bookingInfo.Provider?['name'] ,
                      photolink : bookingInfo.Provider?['photolink']
                    )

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
                                      Text(bookingInfo.Customer?['address'],softWrap: true , overflow: TextOverflow.ellipsis ,maxLines: 2,style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: width*0.04),) ,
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
                            answer: "${bookingInfo.services?['est_duration']} Hours"),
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
                            Pricedistribution(name: "Base Service Price", price: bookingInfo.services?['price']) ,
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
                                  Text(bookingInfo.services?['price'] ,style: GoogleFonts.sora(color: AppPallete.cyan , fontWeight: FontWeight.bold , fontSize: width*0.05),)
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
                                Text(bookingInfo.services?['serv_description'] ,softWrap: true,overflow: TextOverflow.ellipsis ,maxLines: 4,style: TextStyle(color: AppPallete.textHint , fontWeight: FontWeight.w500 , fontSize: width*0.03),)
                              ],
                            ),
                          ),
                        ),
                      ),
                    )

                  ],
                )  ,
                SizedBox(height  : width*0.03),

              ],
            ),
          ),
        );
  }
      ),
      bottomNavigationBar: SafeArea(child: Container(
        height: width*0.2,
        decoration: BoxDecoration(
        color: AppPallete.white ,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(width*0.03) , topRight: Radius.circular(width*0.03)) ,
      ),
      child: Padding(padding: EdgeInsets.all(width*0.04) , child:
              bookingStatus == "Booking Accepted"  ?  Row(

          children: [
            Expanded(
              child: Betterbutton(extPad: 0,
                  fs: width*0.04,
                  onPressed: ()async{
                await custNotificationController.updateCancelStatus(bookingInfo.booking_acc_id);
                await loadStatus();
                setState(() {

                });
                await custNotificationController.insertRejectedBooking(CustRejectedBookingModel(
                    booking_acc_id: bookingInfo.booking_acc_id,
                    service_id: bookingInfo.service_id, provider_id: bookingInfo.provider_id,
                    customer_id: bookingInfo.customer_id,
                    cancelled: "Booking Cancelled By Customer",
                    price: bookingInfo.services?['price'] as int,
                    dateTime: DateTime.now()
                ));


                  },
                  h: width*0.15,
                  w: width*0.45,
                  pad: width*0.03,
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

        ) :  Betterbutton(extPad: 0,
            fs: width*0.04,
            onPressed: (){
              Get.back();
            }, h: width*0.1,
            pad: 0,
            ele: width*0.02,
            br: width*0.03,
            name: "Back",
            backgroundColor: AppPallete.skyBlue,
            foregroundColor: AppPallete.white , w: width*0.5,),

    ),
      )),
    );
  }
}
