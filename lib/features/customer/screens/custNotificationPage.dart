import 'package:fixora/features/customer/controller/CustBookingController.dart';
import 'package:fixora/features/customer/controller/CustNotificationController.dart';
import 'package:fixora/features/customer/screens/widgets/CustNotificationWidget/NotificationCard.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:timeago/timeago.dart' as timeago;
class Custnotificationpage extends StatelessWidget {
  final CustNotificationController custNotificationController = Get.put(CustNotificationController());
  final Custbookingcontroller custbookingcontroller = Get.put(Custbookingcontroller());
  Custnotificationpage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text("Notifications", style: GoogleFonts.sora(fontWeight: FontWeight.bold , fontSize: width*0.05 , color: AppPallete.black),) ,
            SizedBox(width: width*0.02,) ,
            Container(
              decoration: BoxDecoration(
                color: AppPallete.skyBlue.withOpacity(0.2) ,
                borderRadius: BorderRadiusGeometry.circular(width*0.03)
              ),
              child: Padding(
                padding:  EdgeInsets.all(width*0.02),
                child: Obx(()=> Text('${custNotificationController.notificationList.length} NEW' ,textAlign: TextAlign.center ,style: TextStyle(color: AppPallete.royalBlue , fontSize: width*0.02 , fontWeight: FontWeight.bold),)),
              ),
            ),

          ],
        ),
      ),
      body:Obx((){
          if (custNotificationController.isNotfLoaded.value) {
    return const Center(
    child: CircularProgressIndicator(),
    );
    }
          return SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.all(width*0.02),
            child: Column(
              children: [

                   Obx(()=>
                      ListView.builder(
                        itemCount: custNotificationController.notificationList.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context , index){
                          final notificationList = custNotificationController.notificationList[index];
                      return Notificationcard(
                          onPressed : ()async{

                            Get.toNamed(RouteName.custViewBookingPage , arguments: notificationList);
                          },
                          serv_title: notificationList.services?['serv_title'],
                            createdat: timeago.format(notificationList.created_at),
                            bookConf: notificationList.is_accepted ? "Booking Confirmed" : "Booking Rejected",
                            cust_photolink: notificationList.Provider?['photolink'],
                            date: notificationList.serv_date,
                            time: notificationList.serv_time,
                            ConfON: notificationList.is_accepted,
                            pro_name: notificationList.Provider?['name']);
                                       }
                                     ),
                   )
              ],
            ),
          ),
        );
      }
      )
    );
  }
}
