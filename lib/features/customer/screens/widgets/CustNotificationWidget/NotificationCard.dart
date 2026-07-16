import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
class Notificationcard extends StatelessWidget {
  final String cust_photolink;
  final String bookConf;
  final String pro_name;
  final DateTime date;
  final String time;
  final String createdat;
  final bool ConfON;
  final String serv_title;


  const Notificationcard({super.key ,required this.serv_title , required this.createdat , required this.bookConf , required this.cust_photolink , required this.date , required this.time , required this.ConfON , required  this.pro_name});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return
      Padding(
        padding:  EdgeInsets.all(width*0.02),
        child: Container(
          decoration: BoxDecoration(
            color: AppPallete.white,
            border: Border(
              left: BorderSide(
                color: AppPallete.royalBlue,
                width: width*0.01,
              ),

            ),
            boxShadow: [BoxShadow(
              color: AppPallete.borderGray.withOpacity(0.02) ,
              offset: Offset(width*0.02 , width*0.02)
            )],
            borderRadius: BorderRadius.circular(width * 0.03),
          ),

          height: width*0.4,
          child: Padding(
            padding:  EdgeInsets.all(width*0.02),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children : [
                    CircleAvatar(
                    radius: width*0.06,
                    backgroundImage: NetworkImage(cust_photolink ??  "https://this-person-does-not-exist.com/img/avatar-gen847101c60d91995dc78220b8c72739b6.jpg"),
                  ),
                    Positioned(
                        right: 0,
                        top: 0,
                        child: CircleAvatar(
                      backgroundColor: AppPallete.cyanAccent,
                      radius: width*0.01,
                    ))
                  ]
                )  ,
                SizedBox(width: width*0.02,) ,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(bookConf ?? "No Result yet" , style: GoogleFonts.poppins(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: width*0.035),),
                          Spacer() ,
                          Text(createdat ?? "00m Ago"  ,overflow: TextOverflow.ellipsis , maxLines: 1  , softWrap: true ,style: TextStyle(color: AppPallete.gray , fontSize: width*0.025 , fontWeight: FontWeight.w600),) ,
                        ],
                      ) ,
                      SizedBox(height: width*0.02,) ,
                      ConfON == true ?
                      Text(
                        "${pro_name} accepted your ${serv_title} request for ${DateFormat('dd-MM-yy').format(date)} at ${time}", softWrap: true , overflow: TextOverflow.ellipsis , maxLines: 3,style: TextStyle(color: AppPallete.gray , fontWeight: FontWeight.w600 , fontSize: width*0.03),) :
                          Text('${pro_name} rejected your ${serv_title} request for ${date} at ${time}', softWrap: true , overflow: TextOverflow.ellipsis , maxLines: 3,style: TextStyle(color: AppPallete.gray , fontWeight: FontWeight.w600 , fontSize: width*0.03) ),
                          Spacer(),

                          Padding(
                            padding:  EdgeInsets.all(width*0.02),
                            child: Betterbutton(extPad: 0,
                                fs: width*0.03,
                                onPressed: (){
                              Get.toNamed(RouteName.custViewBookingPage);
                                },
                                h: width*0.08,
                                pad: width*0.02,
                                ele: width*0.01,
                                br: width*0.02,
                                name: "View Booking",
                                backgroundColor: AppPallete.royalBlue,
                                foregroundColor: AppPallete.white ,
                            ),
                          )

                    ],
                  ),
                )
              ],
            ),
          ),
            ),
      );
  }
}
