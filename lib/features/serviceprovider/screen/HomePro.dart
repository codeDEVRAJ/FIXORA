import 'package:fixora/features/customer/auth/screen/widget/buttonCust.dart';
import 'package:fixora/features/serviceprovider/auth/controller/authControllerPro.dart';
import 'package:fixora/features/serviceprovider/controller/prohomeController.dart';
import 'package:fixora/features/serviceprovider/screen/widget/earningContainers.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:supabase/supabase.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
class Homepro extends StatelessWidget {
  final ProHomeController proHomeController = Get.find<ProHomeController>();
   Homepro({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Obx(()=>
      Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage("https://wallpapers.com/images/hd/random-person-with-smartphone-png-uco71-3dg32b9mfmiofi6d.png"),
                radius: width*0.06,
              ),
              SizedBox(width: width*0.03,) ,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Welcome Back",softWrap: true,style: TextStyle(color: AppPallete.black.withOpacity(0.5) ,fontSize: width*0.04, fontWeight: FontWeight.w600 ,) ,),
                  SizedBox(height: width*0.01,),
                  Text("Devraj" ,style: GoogleFonts.sora(fontWeight: FontWeight.bold, fontSize: width*0.05, color: AppPallete.black),) ,
                ],
              ),
              Spacer() ,
              Container(
                decoration: BoxDecoration(
                  color: AppPallete.white,
                  borderRadius: BorderRadius.circular(width*0.03) ,
                ),
                child: IconButton(onPressed : (){} , icon: Icon(Icons.notifications_none, color: AppPallete.black, size: width*0.03)),
              ) ,
              Switch(value: proHomeController.isOnline.value,
                  onChanged: (value){
      
                  })
      
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding:  EdgeInsets.all(width*0.02),
              child: Column(children: [
                SizedBox(width: width,
                child: Card(
                  elevation: width*0.03,
                  shadowColor: AppPallete.black.withOpacity(0.2),
                  color: AppPallete.skyBlue.withOpacity(0.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(width*0.03)
                  ),
                  child: Padding(
                    padding:  EdgeInsets.all(width*0.03),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("TODAYS EARNINGS", style: TextStyle(color: AppPallete.textHint ,fontSize: width*0.03, fontWeight: FontWeight.w700),),
                        Text("₹ 500",style: GoogleFonts.sora(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: width*0.1),),
                        SizedBox(height: width*0.03,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Earningcontainers(
                                name: "Monthly Total",
                                answer: "₹ 450"),
                            SizedBox(width: width*0.06,) ,
                            Earningcontainers(
                                name: "Jobs Done",
                                answer: "120",
                               )
                          ],
                        )

                      ],
                    ),
                  ),
                ),
                ),
                
              ],),
            ),
          ),
      
        )
      ),
    );
  }
}
