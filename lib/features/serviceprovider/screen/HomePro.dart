import 'package:fixora/features/customer/auth/screen/widget/buttonCust.dart';
import 'package:fixora/features/customer/controller/CustBookingController.dart';
import 'package:fixora/features/customer/model/custBookingModel.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/categoriesBox.dart';
import 'package:fixora/features/serviceprovider/auth/controller/authControllerPro.dart';
import 'package:fixora/features/serviceprovider/controller/proBookingController.dart';
import 'package:fixora/features/serviceprovider/controller/proProfileController.dart';
import 'package:fixora/features/serviceprovider/controller/proaddservicecontroller.dart';
import 'package:fixora/features/serviceprovider/controller/prohomeController.dart';
import 'package:fixora/features/serviceprovider/model/ProBookingAcceptModel.dart';
import 'package:fixora/features/serviceprovider/screen/widget/HomeWidgetspro/earningContainers.dart';
import 'package:fixora/features/serviceprovider/screen/widget/HomeWidgetspro/incomingrequestpro.dart';
import 'package:fixora/features/serviceprovider/screen/widget/Homewidgetspro/QuickActionPro.dart';
import 'package:fixora/features/serviceprovider/screen/widget/Homewidgetspro/RecentReviewsSection.dart';
import 'package:fixora/features/serviceprovider/screen/widget/Homewidgetspro/TodaysScedulePRo.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:supabase/supabase.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';


class Homepro extends StatelessWidget {
  final ProHomeController proHomeController = Get.find<ProHomeController>();
  final ProProfileController proProfileController = Get.put(ProProfileController());
  final proAddserviceController proaddservicecontroller = Get.put(proAddserviceController());
  final ProBookingController proBookingController = Get.put(ProBookingController());
  final Custbookingcontroller custbookingcontroller = Get.put(Custbookingcontroller());


  Homepro({super.key});
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Obx(()=>
     proProfileController.isProProfileLoaded.value ? Center(child: CircularProgressIndicator(),)  :Scaffold(
        appBar: AppBar(
          title: Obx(()=>
             Row(
              children: [
                InkWell(
                  onTap: (){
                    proHomeController.currentIndex.value = 2;
                  },
                  child: CircleAvatar(
                    backgroundImage: proProfileController.ProData.value?.photolink != null && proProfileController.ProData.value!.photolink!.isNotEmpty ? NetworkImage(proProfileController.ProData.value!.photolink!) : NetworkImage("https://tse2.mm.bing.net/th/id/OIP.KAEr3oIB8Wzk2NzLh4pLZQHaHa?w=1920&h=1920&rs=1&pid=ImgDetMain&o=7&rm=3"),
                    radius: width*0.06,
                  ),
                ),
                SizedBox(width: width*0.03,) ,
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Welcome Back",overflow: TextOverflow.ellipsis,style: TextStyle(color: AppPallete.black.withOpacity(0.5) ,fontSize: width*0.04, fontWeight: FontWeight.w600 ,) ,),
                      SizedBox(height: width*0.01,),
                      Text(proProfileController.ProData.value!.name ?? "",style: GoogleFonts.sora(fontWeight: FontWeight.bold, fontSize: width*0.05, color: AppPallete.black),) ,
                    ],
                  ),
                ),
                Spacer() ,
                Container(
                  decoration: BoxDecoration(
                    color: AppPallete.white,
                    borderRadius: BorderRadius.circular(width*0.03) ,
                  ),
                  child: IconButton(onPressed : (){
                    proHomeController.currentIndex.value = 1;
                  } , icon: Icon(Icons.notifications_none, color: AppPallete.black, size: width*0.03)),
                ) ,
                Switch(value: proHomeController.isOnline.value,
                    onChanged: (value){

                    })

              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(onPressed: (){
          Get.toNamed(RouteName.addserviceproPage);
        }, shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(width*0.04),),elevation: width*0.03,splashColor: AppPallete.purple.withOpacity(0.3),foregroundColor: AppPallete.black,backgroundColor: AppPallete.offWhite , child: Icon(Icons.home_repair_service_outlined,size: width*0.04,color: AppPallete.black,),),
        body: PopScope(
          canPop: true,
          onPopInvokedWithResult: (didPop , result)async{
            if(didPop){
              await proHomeController.getTotalTodaysMoney();
             await proHomeController.getTotalMonthData();
              await proBookingController.LoadAllBookingReq();
              await proBookingController.getAccBokingByDate(true, proBookingController.selectedDate.value);
            }
          },
          child: SingleChildScrollView(
            child: Center(
              child: Padding(
                padding:  EdgeInsets.all(width*0.03),
                child: Column(children: [

                  SizedBox(width: width,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: AppPallete.blueGradient,
                      borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
                      boxShadow: [BoxShadow(
                        color: AppPallete.offWhite,
                        blurRadius: width*0.02,
                        spreadRadius: width*0.02
                      )],
                    ),
                    child: Padding(
                      padding:  EdgeInsets.all(width*0.03),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Revenue Overview" ,style: GoogleFonts.sora(fontWeight: FontWeight.bold , fontSize: width*0.05, color: AppPallete.royalBlue),),
                          SizedBox(height: width*0.05,),
                          Text("TODAYS EARNINGS", style: TextStyle(color: AppPallete.black.withOpacity(0.7) ,fontSize: width*0.03, fontWeight: FontWeight.w700),),
                          Obx(()=> Text("₹ ${proHomeController.total.value}",style: GoogleFonts.sora(color: AppPallete.royalBlue , fontWeight: FontWeight.bold , fontSize: width*0.1),)),
                          SizedBox(height: width*0.03,),

                              SizedBox(
                                height : width*0.4,
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: [
                                      Obx(
                                      ()=> Earningcontainers(
                                            name: "Monthly Total",
                                            iconData: Icons.wallet,
                                            color: AppPallete.purple,
                                            answer: "₹ ${proHomeController.totalMonth.value}"),
                                      ),
                                      Obx(()=>Earningcontainers(
                                          name: "Jobs Done",
                                          iconData: Icons.timeline,
                                          color: AppPallete.lightGreen,
                                          answer: proHomeController.totalJobs.value.toString(),
                                        ),
                                      ),
                                      Earningcontainers(
                                        name: "AVG Rating",
                                        iconData: Icons.star_border_purple500,
                                        color: AppPallete.deepOrange,
                                        answer: "4.5",
                                      )
                                    ],
                                  ),
                                ),
                              )



                        ],
                      ),
                    ),
                  ),
                  ),

                  SizedBox(height : width *0.03) ,

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Text("Incoming Requests" ,style: TextStyle(color: AppPallete.black , fontSize: width*0.04 , fontWeight: FontWeight.bold),) ,
                          Spacer(),
                          Text("View All" ,style: TextStyle(color: AppPallete.skyBlue , fontWeight: FontWeight.w600 , fontSize: width*0.03),) ,
                          SizedBox(width: width*0.02,),
                          Icon(CupertinoIcons.forward , size: width*0.04 , color: AppPallete.skyBlue,) ,

                        ],
                      ) ,
                      SizedBox(height: width*0.03,) ,

                      Obx(()=>
                      proBookingController.BookingReqList.isNotEmpty ?
                        SizedBox(
                          height: width*0.8,
                          child: RefreshIndicator(
                            onRefresh: ()async{
                          await  proBookingController.LoadAllBookingReq();
                            },
                            child: ListView.builder(
                                itemCount: proBookingController.BookingReqList.length,
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context , index){
                                  final req = proBookingController.BookingReqList[index];
                                  return Incomingrequestpro(
                                      date : DateFormat('dd/MM/yyy').format(req.serv_date),
                                      time : req.serv_time,
                                      photoUrl: req.cust_photolink ?? "https://tse2.mm.bing.net/th/id/OIP.GhYgUoqQoavziBASDjkEJgHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3",
                                      name: req.cust_name ?? "Name",
                                      address: req.serv_cust_add ?? "Address",
                                      reqServ: req.serv_title ?? "Service",
                                      totalRs: req.serv_price ?? "Price" ,
                                      onPressed1 : ()async{
                                        await proBookingController.acceptBookingreq(
                                          ProBookingaccModel(service_id: req.service_id,
                                              provider_id: req.provider_id,
                                              customer_id: req.customer_id,
                                              serv_date: req.serv_date,
                                              serv_time: req.serv_time,
                                              serv_paymethod: req.serv_paymethod,
                                              is_booking_acc: false,
                                            booking_requested_at: req.created_at,
                                            booking_accepted_at: DateTime.now(),
                                            work_started_at: null,
                                            work_completed_at: null ,
                                            status: "Booking Rejected"
                                          ) ,
                                        );
                                        await proBookingController.deleteBookingReq(
                                          req
                                        );

                                    },
                                      onPressed2 : ()async{
                                        try{
                                       final accepted = await proBookingController.acceptBookingreq(
                                          ProBookingaccModel(service_id: req.service_id,
                                              provider_id: req.provider_id,
                                              customer_id: req.customer_id,
                                         serv_date: req.serv_date,
                                              serv_time: req.serv_time,
                                            serv_paymethod: req.serv_paymethod,
                                              is_booking_acc: true ,
                                              booking_requested_at:req.created_at,
                                              booking_accepted_at: DateTime.now(),
                                              work_started_at: null,
                                              work_completed_at: null ,
                                              status: "Booking Accepted"

                                          ) ,
                                        );
                                       if(accepted!= null) {

                                         await proBookingController
                                             .deleteBookingReq(
                                             req
                                         );

                                       }}catch(e){
                                          print(e.toString());
                                          Get.snackbar("Error", e.toString());
                                        }
                                    }
                                  );
                            }),
                          )
                        ) : Container(
                        child: Center(
                          child: Text("No Requests " ,style: TextStyle(color: AppPallete.black , fontSize: width*0.04 , fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
                        ),
                      )
                      ) ,


                    ],
                  ),
                  SizedBox(height: width*0.03,) ,
                  Column(
                    children: [
                      Row(
                        children: [
                          Text("Today's Schedule",style: TextStyle(color: AppPallete.black , fontSize: width*0.04 , fontWeight: FontWeight.bold),),
                          Spacer() ,
                          Text("View All" ,style: TextStyle(color: AppPallete.royalBlue, fontWeight: FontWeight.bold , fontSize: width*0.03),),
                          IconButton(onPressed: (){
                            proHomeController.currentIndex.value = 1;
                          },
                              icon: Icon(CupertinoIcons.forward , size: width*0.03 , color: AppPallete.royalBlue,)) ,
                        ],
                      ),
                      SizedBox(height: width*0.03,) ,
                      Obx(()=>
                      proBookingController.searchedByDateList.isEmpty ? Container(
                        width: width,
                        decoration: BoxDecoration(
                          color: AppPallete.white,
                          borderRadius: BorderRadiusGeometry.circular(width*0.04) ,
                        ),
                        child: Padding(
                          padding:  EdgeInsets.all(width*0.03),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(" No Bookings Today " ,softWrap: true,overflow: TextOverflow.ellipsis ,maxLines: 2, style: TextStyle(color: AppPallete.black ,fontWeight: FontWeight.bold , fontSize: width*0.04),),
                              SizedBox(height: width*0.03,) ,
                              Padding(
                                padding:  EdgeInsets.all(width*0.04),
                                child: Text("  You're free today.New bookings will appear here once customers book you. " , textAlign: TextAlign.center ,softWrap: true,overflow: TextOverflow.ellipsis ,maxLines: 5, style: TextStyle(color: AppPallete.black ,fontWeight: FontWeight.bold , fontSize: width*0.04),),
                              ),

                            ],
                          ),
                        ),

                      ):
                         ListView.builder(
                           physics: NeverScrollableScrollPhysics(),
                           shrinkWrap: true,
                           itemCount: proBookingController.searchedByDateList.length,
                           itemBuilder: (context , index) {
                             final TodaysBookList = proBookingController.searchedByDateList[index];
                             return Todaysscedulepro(
                                 address: TodaysBookList.Customer?['address'] ?? "Address",
                                 name: TodaysBookList.Customer?['name']??"Name",
                                 photoUrl:TodaysBookList.Customer?['photolink'] ?? "https://wallpapers.com/images/hd/random-person-with-smartphone-png-uco71-3dg32b9mfmiofi6d.png",
                                 rupees: TodaysBookList.services?['price'] ?? "00",
                                 service:TodaysBookList.services?['serv_title'] ?? "Service");
                           }
                         ),
                      )


                    ],
                  ),
                  SizedBox(height: width*0.03,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                          Text("Quick Action" ,style: TextStyle(color: AppPallete.black ,fontSize: width*0.04 , fontWeight: FontWeight.bold),),
                      SizedBox(height: width*0.03,) ,
                      Container(
                        decoration: BoxDecoration(
                          color: AppPallete.white ,
                          borderRadius: BorderRadiusGeometry.circular(width*0.03),
                          border: Border.all(color: AppPallete.textHint , width: width*0.002) ,boxShadow: [
                            BoxShadow(
                              color: AppPallete.textHint.withOpacity(0.2),
                              blurRadius: width*0.02 ,
                              spreadRadius: width*0.02
                            )
                        ]
                        ),
                        child: Padding(padding: EdgeInsets.all(width*0.03),
                          child: GridView.count(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                              crossAxisCount: 3,
                            crossAxisSpacing: width*0.03,
                            mainAxisSpacing: width*0.03,
                            childAspectRatio: 0.9,
                            children: [
                              Quickactionpro(iconData : Icons.wallet_rounded, name: "WALLET",onPressed: (){
                                proHomeController.currentIndex.value = 2;
                              },) ,
                              Quickactionpro(iconData : Icons.stacked_line_chart, name: "INSIGHTS", onPressed: (){
                                proHomeController.currentIndex.value = 2;
                              },) ,
                              Quickactionpro(iconData : Icons.cleaning_services_sharp, name: "ADD SERVICE", onPressed: (){
                                Get.toNamed(RouteName.addserviceproPage);
                              },) ,
                              Quickactionpro(iconData : Icons.person, name: "PROFILE",onPressed: (){
                      proHomeController.currentIndex.value = 2;
                      },)
                            ],
                          ),
                        ),
                      )

                    ],
                  ),
                  SizedBox(height: width*0.03,),
                  ListView(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("SAFETY TIPS" ,softWrap: true, style: GoogleFonts.sora(color: AppPallete.black , fontSize: width*0.04 , fontWeight: FontWeight.bold),) ,
                        SizedBox(height: width*0.03,) ,


                       Container(
                         width: width,
                         decoration: BoxDecoration(
                           color: AppPallete.white ,
                           borderRadius: BorderRadiusGeometry.circular(width*0.04) ,
                         ),
                         child: Padding(
                           padding:  EdgeInsets.all(width*0.03),
                           child: Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               mainAxisAlignment: MainAxisAlignment.start,
                               children: [
                                 Text("  • Verify the customer's identity.", textAlign: TextAlign.start ,softWrap: true,overflow: TextOverflow.ellipsis ,maxLines: 5, style: GoogleFonts.poppins(color: AppPallete.black ,fontWeight: FontWeight.bold , fontSize: width*0.03)),
                             Text(" • Discuss the final cost before work starts.", textAlign: TextAlign.start ,softWrap: true,overflow: TextOverflow.ellipsis ,maxLines: 5, style: GoogleFonts.poppins(color: AppPallete.black ,fontWeight: FontWeight.bold , fontSize: width*0.03)),
                             Text(" • Never ask extra amount from customer.", textAlign: TextAlign.start ,softWrap: true,overflow: TextOverflow.ellipsis ,maxLines: 5, style: GoogleFonts.poppins(color: AppPallete.black ,fontWeight: FontWeight.bold , fontSize: width*0.03)),
                             Text(" • Report suspicious behavior of customer.", textAlign: TextAlign.start ,softWrap: true,overflow: TextOverflow.ellipsis ,maxLines: 5, style: GoogleFonts.poppins(color: AppPallete.black ,fontWeight: FontWeight.bold , fontSize: width*0.03))


                           ]

                                                 ),
                         )
                       )

                      ],
                    ),
                ]
                  )

                ],),
              ),
            ),

          ),
        )
      ),
    );
  }
}
