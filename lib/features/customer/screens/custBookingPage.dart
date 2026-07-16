import 'package:fixora/features/customer/controller/CustProfileController.dart';
import 'package:fixora/features/customer/model/custservicemodel.dart';
import 'package:fixora/features/customer/screens/widgets/CustBookingPagewidgets/paymentButtons.dart';
import 'package:fixora/features/customer/screens/widgets/CustBookingPagewidgets/pricedistribution.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fixora/features/customer/screens/widgets/CustBookingPagewidgets/infocontainer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fixora/features/customer/controller/CustBookingController.dart';
import 'package:intl/intl.dart';

class Custbookingpage extends StatelessWidget {
  Custbookingpage({super.key});
  final CustServiceModel service = Get.arguments;
  final Custbookingcontroller custbookingcontroller = Get.put(Custbookingcontroller());
  final CustProfileController custProfileController = Get.find<CustProfileController>();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding:  EdgeInsets.fromLTRB(width*0.03 , width*0.02 , width*0.02 , width*0.02),
          child: CircleAvatar(
            radius: width*0.1,
            backgroundColor: AppPallete.white,
            child: IconButton(onPressed: (){
                Get.back();
              },
                  icon: Icon(CupertinoIcons.back , color: AppPallete.black ,size: width*0.04 ,)),
            ),
        ),
        title: Column(
            children: [

              Padding(
                padding:  EdgeInsets.all(width*0.02),
                child: Text("BOOKING" ,style: GoogleFonts.sora(color: AppPallete.black , fontSize:width*0.03 , fontWeight: FontWeight.w600 ),),
              ),
              Container(
                width: width*0.1,
                height: width*0.01,
                decoration: BoxDecoration(
                  color: AppPallete.cyanAccent
                ),
              )
            ],
          ),

        centerTitle: true,
        backgroundColor: AppPallete.transparent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(width*0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:  EdgeInsets.only(left: width*0.05 ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppPallete.cyanAccent.withOpacity(0.1) ,
                        borderRadius: BorderRadiusGeometry.circular(width*0.02)
                      ),
                      child: Padding(
                        padding:  EdgeInsets.fromLTRB( width*0.02 ,width*0.008 ,width*0.02,width*0.008),
                        child: Text(service.category ?? "Category",style: TextStyle(color: AppPallete.cyanAccent , fontWeight: FontWeight.bold ,fontSize: width*0.02),),
                      ),
                    ),
                  ),

              SizedBox(height: width*0.04,) ,
                  Text(service.title ?? "Title", overflow: TextOverflow.ellipsis , maxLines: 2 ,style: GoogleFonts.sora(color: AppPallete.black ,fontSize: width*0.1, fontWeight: FontWeight.w900),)
                ],
              ) ,
              SizedBox(height: width*0.03,) ,
              SizedBox(
                width: width , 
                child: Card(
                  elevation: width*0.03,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(width*0.04)
                  ),
                  margin: EdgeInsets.all(width*0.02),
                  shadowColor: AppPallete.blueGrey.withOpacity(0.2),
                  color: AppPallete.white,
                  child: Padding(
                    padding:  EdgeInsets.all(width*0.03),
                    child: Row(
                      children: [
                        Stack(
                    children: [

                      CircleAvatar(
                        backgroundImage: NetworkImage(service.Provider?['photolink']??"https://tse3.mm.bing.net/th/id/OIP.ctLCSX9vGeOzsUAtg36-lQHaHa?rs=1&pid=ImgDetMain&o=7&rm=3l"),
                        radius: width*0.08,
                      ),
                      Positioned(
                          right: 0,
                          bottom: 0,
                          child: CircleAvatar(
                        backgroundColor: AppPallete.green,
                        radius: width*0.02,
                      ))
                    ]

                        ) ,
                        SizedBox(width: width*0.02,) ,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(service.Provider?['name']??"Provider" ,style: GoogleFonts.poppins(fontWeight: FontWeight.bold , fontSize: width*0.05 , color: AppPallete.black),) ,
                            SizedBox(height: width*0.02,) ,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.star_border_purple500 , size: width*0.05 ,color: AppPallete.yellow ,) ,
                                SizedBox(width: width*0.01,)  ,
                                Text("4.9" , style: TextStyle(color: AppPallete.black ,fontSize: width*0.04 , fontWeight: FontWeight.bold),) ,
                                SizedBox(width: width*0.02,)  ,
                                Text("* 142 jobs completed" ,style: TextStyle(color: AppPallete.gray , fontWeight: FontWeight.w500 ,fontSize: width*0.032), ) ,

                              ],
                            )
                          ],
                        )

                      ],
                    ),
                  ),
                ),
              ),
              LayoutBuilder(
                  builder: (BuildContext context , BoxConstraints constraint){
                    double maxWidth = constraint.maxWidth;
                    return SizedBox(
                      width: maxWidth,
                      child: Card(
                        margin: EdgeInsets.all(maxWidth*0.02),
                        elevation: maxWidth*0.03,
                        color: AppPallete.white,
                        shadowColor: AppPallete.blueGrey.withOpacity(0.3),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(maxWidth*0.08)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                           Padding(
                             padding:  EdgeInsets.only(left: maxWidth*0.04 , top: maxWidth*0.03),
                             child: Row(
                               children: [
                                 Row(
                                   mainAxisSize: MainAxisSize.min,
                                   children: [
                                     Icon(Icons.access_time_rounded, size: maxWidth*0.06 , color: AppPallete.cyanAccent,),
                                     SizedBox(width: maxWidth*0.03,) ,
                                     Column(
                                       crossAxisAlignment: CrossAxisAlignment.start,
                                       children: [
                                         Text("TIME " ,style: GoogleFonts.sora(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.w600),),
                                     SizedBox(height: maxWidth*0.01,) ,

                                     Obx(()=>GestureDetector(
                                       onTap: ()async{
                                         final TimeOfDay? time = await showTimePicker(context: context, initialTime: TimeOfDay.now(), builder: (context ,child){
                                           return Theme(data: Theme.of(context).copyWith(
                                               colorScheme: ColorScheme.light(
                                                   primary: AppPallete.royalBlue ,
                                                   onPrimary: AppPallete.white ,
                                                   surface: AppPallete.white ,
                                                   onSurface: AppPallete.black
                                               )
                                           ) , child: child!);
                                         });
                                         if(time != null){
                                           custbookingcontroller.atTime.value = time.format(context);
                                         }
                                       },
                                       child: Container(
                                         width: maxWidth*0.35,
                                         padding: EdgeInsets.all(maxWidth*0.03),
                                         decoration: BoxDecoration(
                                             color: AppPallete.white ,
                                             borderRadius: BorderRadiusGeometry.circular(maxWidth*0.03),
                                             border: Border.all(
                                                 color: AppPallete.cyanAccent,
                                             )
                                         ),
                                         child: Text(custbookingcontroller.atTime.value   ,  softWrap: true ,textAlign: TextAlign.center,style: GoogleFonts.poppins(color: AppPallete.black ,fontSize: maxWidth*0.04 , fontWeight: FontWeight.bold),),
                                       ),
                                     )),
                                       ],
                                     ) ,
                                   ],
                                 ),
                                 SizedBox(width: maxWidth*0.02,),
                                 Row(
                                   mainAxisSize: MainAxisSize.min,
                                   children: [
                                     Icon(Icons.date_range_outlined , color: AppPallete.cyanAccent,size: maxWidth*0.06,) ,
                                     SizedBox(width: maxWidth*0.04,) ,
                                     Column(
                                       crossAxisAlignment: CrossAxisAlignment.start,
                                       children: [
                                         Text("DATE" ,style: GoogleFonts.sora(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.w600),) ,
                                         SizedBox(height: maxWidth*0.02,) ,
                                         Obx(()=>
                                         GestureDetector(
                                           onTap: ()async{
                                             final DateTime? date = await showDatePicker(context: context,
                                                 builder: (context , child){
                                               return Theme(data: Theme.of(context).copyWith(colorScheme: ColorScheme.dark(

                                                   primary: AppPallete.royalBlue ,
                                                   onPrimary: AppPallete.white ,
                                                   surface: AppPallete.white ,
                                                   onSurface: AppPallete.black
                                               ) ), child: child!);
                                                 },
                                                 firstDate: DateTime.now(),
                                                 initialDate: DateTime.now(),

                                                 lastDate: DateTime(2035)
                                             );
                                             if(date != null){
                                               custbookingcontroller.currentDate.value = date;
                                             }
                                           },
                                           child: Container(
                                             width: maxWidth*0.35,
                                             padding: EdgeInsets.all(maxWidth*0.03),
                                             decoration: BoxDecoration(
                                                 color: AppPallete.white ,
                                                 borderRadius: BorderRadiusGeometry.circular(maxWidth*0.03),
                                                 border: Border.all(
                                                   color: AppPallete.cyanAccent,
                                                 )
                                             ),
                                             child: Text(
                                               custbookingcontroller.currentDate.value == null ? "Date" :
                                               DateFormat('dd MMM yyyy').format(custbookingcontroller.currentDate.value!),  softWrap: true ,textAlign: TextAlign.center,style: GoogleFonts.poppins(color: AppPallete.black ,fontSize: maxWidth*0.04 , fontWeight: FontWeight.bold),),
                                           ),
                                         )
                                         ) ,
                                       ],
                                     )
                                   ],
                                 )
                               ],
                             ),
                           ),


                            SizedBox(height: maxWidth*0.04,) ,
                            Infocontainer(wd: maxWidth,
                                iconData: Icons.location_on_outlined,
                                name: "LOCATION" , content: custProfileController.CustData.value!.address,) ,
                            SizedBox(height: maxWidth*0.04,) ,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Infocontainer(wd: maxWidth*0.4,
                                    iconData: Icons.people_alt_outlined,
                                    name: "TEAM SIZE" , content: "1 Person",),
                                SizedBox(width: maxWidth*0.02,) ,
                                Infocontainer(wd: maxWidth*0.4,
                                    iconData: Icons.timelapse,
                                    name: "Duration" ,content: service.duration??"0 Hours",) ,
                              ],
                            ) ,

                            SizedBox(height: maxWidth*0.02,) ,
                            Divider(color: AppPallete.gray ,thickness: maxWidth*0.003, endIndent: maxWidth*0.05 ,indent: maxWidth*0.05,),
                            SizedBox(height: maxWidth*0.04,),
                            Padding(
                              padding:  EdgeInsets.all(maxWidth*0.02),
                              child: Column(
                                children: [
                                  Pricedistribution(name: "Base Price",
                                      price: service.price??"Price") ,
                                  Pricedistribution(name: "Materials", price: "0"),
                                  Pricedistribution(name: "GST", price: "0")
                                ],
                              ),
                            ) ,
                            SizedBox(height: maxWidth*0.02,) ,
                            Divider(color: AppPallete.gray ,thickness: maxWidth*0.003, endIndent: maxWidth*0.05 ,indent: maxWidth*0.05,),
                            SizedBox(height: maxWidth*0.04,),
                            Padding(
                              padding:  EdgeInsets.fromLTRB(maxWidth*0.04 , maxWidth*0.02 , maxWidth*0.04 ,maxWidth*0.04),
                              child: Row(
                                children: [
                                  Text("Total Amount" ,style: GoogleFonts.sora(color: AppPallete.black, fontWeight: FontWeight.bold ,fontSize: maxWidth*0.05),) ,
                                  Spacer() ,
                                  Text("₹ ${service.price}" ,style: GoogleFonts.sora(color: AppPallete.cyanAccent , fontSize: maxWidth*0.07, fontWeight: FontWeight.bold),)
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    );

                  }),

              Padding(
                padding:  EdgeInsets.all(width*0.02),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline , size: width*0.05, color: AppPallete.cyanAccent,) ,
                        SizedBox(width: width*0.03,) ,
                        Text("PROVIDER NOTES" ,style: GoogleFonts.sora(color: AppPallete.gray , fontWeight: FontWeight.bold , fontSize: width*0.04),) ,
                      ],
                    ),
                    SizedBox(height: width*0.04,) ,
                    Container(
                      width: width,
                      margin: EdgeInsets.all(width*0.02),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppPallete.gray , width: width*0.001 , strokeAlign: BorderSide.strokeAlignCenter),
                        borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
                        color: AppPallete.white
                      ),
                      child: Padding(
                        padding:  EdgeInsets.all(width*0.03),
                        child: Text(service.desc??"Description", softWrap: true ,maxLines: 4,overflow: TextOverflow.ellipsis  , style: TextStyle(color: AppPallete.gray , fontSize: width*0.03 , fontWeight: FontWeight.w600),),
                      ),
                    )
                  ],
                ),
              ) ,
              SizedBox(height: width*0.03,) ,
              Padding(
                padding:  EdgeInsets.all(width*0.02),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("PAYMENT METHOD" ,style: GoogleFonts.sora(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.bold),)  ,
                    SizedBox(height: width*0.03,) ,
                    Obx(()=>
                       Row(

                        children: [
                          Paymentbuttons(cardColor: custbookingcontroller.paymentMethodChoose.value == 1 ? AppPallete.cyanAccent  : AppPallete.white,
                              iconColor: custbookingcontroller.paymentMethodChoose.value == 1 ? AppPallete.black : AppPallete.cyanAccent,
                              iconData: Icons.account_balance_wallet_outlined,
                              desc: "Secure & instant",
                              methodName: "Pay Now" ,
                            iconText: "UPI",
                            onPressed : (){
                              custbookingcontroller.paymentMethodChoose.value =1;
                            }
                          ) ,
                          Paymentbuttons(cardColor: custbookingcontroller.paymentMethodChoose.value == 2? AppPallete.cyanAccent  : AppPallete.white,
                            iconColor: custbookingcontroller.paymentMethodChoose.value == 2? AppPallete.black : AppPallete.cyanAccent,
                            iconData: Icons.currency_rupee,
                            desc: "Cash / After Work",
                            methodName: "Pay Later" ,
                            iconText: "CAW",
                            onPressed: (){
                            custbookingcontroller.paymentMethodChoose.value =2;
                            },
                          )
                        ],
                      ),
                    )
                  ],
                ),
              )

            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(child: Container(
        decoration: BoxDecoration(
          color: AppPallete.white.withOpacity(0.02),
          borderRadius: BorderRadius.only(topRight: Radius.circular(width*0.03) , topLeft: Radius.circular(width*0.03)) ,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
          Betterbutton(extPad: width*0.02,
              fs: width*0.06,
              onPressed: ()async{
            try{
              if(custbookingcontroller.atTime.value.isEmpty && custbookingcontroller.currentDate.value == null){
                Get.snackbar("Time And Date", "Please select date and time" );
                return;
              }
              await custbookingcontroller.sendBookingRequest(
                  service.id!,
                  service.Provider?['id'],
                  service.title,
                  service.desc,
                  service.price,
                  custProfileController.CustData.value!.address,
                  custbookingcontroller.atTime.value,
                  custbookingcontroller.currentDate.value!,
                  custProfileController.CustData.value!.name,
                  custProfileController.CustData.value!.photolink,
                  custbookingcontroller.paymentMethodChoose.value ==1 ? "UPI Method" : "Cash After Work" ,
                  false

              );
              if(custbookingcontroller.isRequestSend.value){
                Get.snackbar("Success", "Booking request has been send successfully");
                Get.offAllNamed(RouteName.custbottomnavPage);
              }else{
                Get.snackbar("Failure", "Booking request cant be send due to error" );
              }

            }catch(e){
              Get.snackbar("Error", e.toString() );
              print(e);
            }

              },
              h: width*0.15,
              pad: width*0.01,
              ele: width*0.03,
              br: width*0.03,
              name: "Confirm Booking",
              backgroundColor: AppPallete.deepOrange.withOpacity(0.8),
              foregroundColor: AppPallete.black ,
          w: width*0.8,) ,
            SizedBox(height: width*0.03,) ,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Icon(Icons.security , size: width*0.03,color: AppPallete.gray,) ,
              SizedBox(width: width*0.02,) ,
              Text("You will be charged only after provider accepts" ,overflow: TextOverflow.ellipsis, maxLines: 2 , softWrap: true ,style: TextStyle(color: AppPallete.gray , fontWeight: FontWeight.w500 , fontSize: width*0.025),)
            ],)

        ],),
      )
      )
    );
  }
}
