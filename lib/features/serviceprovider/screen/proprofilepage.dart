import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/features/serviceprovider/controller/proProfileController.dart';
import 'package:fixora/features/serviceprovider/controller/proaddservicecontroller.dart';
import 'package:fixora/features/serviceprovider/controller/prohomeController.dart';
import 'package:fixora/features/serviceprovider/screen/widget/HomeWidgetspro/earningContainers.dart';
import 'package:fixora/features/serviceprovider/screen/widget/ProProfilePageWidget/ServiceOfferProProfile.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
class Proprofilepage extends StatelessWidget {
  final ProHomeController proHomeController = Get.find<ProHomeController>();
  final proAddserviceController proaddserviceController = Get.find<proAddserviceController>();
  final ProProfileController proProfileController = Get.find<ProProfileController>();
   Proprofilepage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return  Obx(()=>
        proProfileController.isProProfileLoaded.value ? Center(child: CircularProgressIndicator(),) :
        Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Profile",style: GoogleFonts.sora(fontWeight: FontWeight.bold, fontSize: width*0.05  , color: AppPallete.black),),
              Spacer(),
              Icon(Icons.settings,size: width*0.04 ,color: AppPallete.black,)
            ],
          ),
            centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding:  EdgeInsets.all(width*0.03),
              child: Column(
                children: [

                  SizedBox(width: width,
                  child: Card(
                    elevation: width*0.03,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(width*0.03)
                    ),
                    shadowColor: AppPallete.black.withOpacity(0.2),
                    color: AppPallete.white,
                    child:Padding(
                      padding:  EdgeInsets.all(width*0.03),
                      child: Column(
                        mainAxisSize:MainAxisSize.min ,
                        children: [
                          Stack(
                            children: [
                              CircleAvatar(
                                backgroundImage: proProfileController.ProData.value?.photolink != null && proProfileController.ProData.value!.photolink!.isNotEmpty? NetworkImage(proProfileController.ProData.value!.photolink!): NetworkImage("https://wallpapers.com/images/hd/smiling-random-person-graphic-png-cou36-cz4hh3lx0cu26k71.png"),
                                radius: width*0.2,
                                backgroundColor: AppPallete.offWhite,
                              ),
                              Positioned(
                                  right: 0,
                                  bottom: 0,
                                  child: CircleAvatar(
                                    radius: width*0.05,
                                    child: Icon(Icons.camera_alt_outlined , color: AppPallete.white , size: width*0.04,),
                                  ))
                            ],
                          ),
                          SizedBox(height: width*0.02,),
                          Text(proProfileController.ProData.value!.name  ?? "",style: GoogleFonts.sora(color: AppPallete.black , fontSize: width*0.05 , fontWeight: FontWeight.bold),) ,
                          SizedBox(height: width*0.02,),
                          Text(proProfileController.ProData.value!.profession ?? "",style: TextStyle(color: AppPallete.textHint , fontWeight: FontWeight.w500 , fontSize: width*0.04),) ,
                          SizedBox(height: width*0.02,) ,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: AppPallete.amber.withOpacity(0.3) ,
                                  borderRadius: BorderRadiusGeometry.circular(width*0.02)
                                ),
                                child: Padding(
                                  padding:  EdgeInsets.all(width*0.01),
                                  child: Row(
                                    children: [Icon(Icons.star_border , size: width*0.02,color: AppPallete.amber ,) ,
                                    Text("4.9" ,style: TextStyle(color: AppPallete.amber , fontSize: width*0.03 , fontWeight: FontWeight.bold),)
                                    ],

                                  ),
                                ),
                              ) ,
                              SizedBox(width: width*0.04,) ,
                              Text("*", style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: width*0.03),) ,
                              SizedBox(width: width*0.04,) ,
                              Text("${proHomeController.totalJobs.value}  jobs" ,style: TextStyle(color: AppPallete.textHint , fontSize: width*0.04 , fontWeight: FontWeight.w500),)
                            ],
                          ) ,
                          SizedBox(height: width*0.03,) ,
                          Container(
                            width: width*0.8,
                            decoration: BoxDecoration(
                              color: AppPallete.offWhite,
                              borderRadius: BorderRadiusGeometry.circular(width*0.03),

                            ),
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(width*0.03 ,width*0.03 ,width*0.01,width*0.03),
                              child: Row(
                                children: [
                                  Text("Available Now" ,style: TextStyle(color: AppPallete.black , fontWeight:FontWeight.bold , fontSize: width*0.05 ),) ,
                                  Spacer(),
                                  Switch(
                                      value: proHomeController.isOnline.value,
                                      onChanged: (value){
                                      })

                                ],
                              ),
                            ),
                          ) ,


                        ],
                      ),
                    ),
                  ),
                  ),
                  SizedBox(height: width*0.03,),
                  SizedBox(
                    height : width*0.4,

                    child: Card(
                      elevation: width*0.03,
                      color: AppPallete.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(width*0.02)
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Earningcontainers(
                                name: "Today",
                                iconData: Icons.timeline_rounded,
                                color: AppPallete.green,
                                answer: "₹ ${proHomeController.total.value}"),
                            Earningcontainers(
                              name: "Jobs",
                              iconData: Icons.timelapse_rounded,
                              color: AppPallete.royalBlue,
                              answer: proHomeController.totalJobs.value.toString() ?? "",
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
                    ),
                  ) ,
                  SizedBox(height: width*0.02, ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text("Services Offered",style: TextStyle(color: AppPallete.black , fontSize: width*0.05 , fontWeight: FontWeight.bold),) ,
                          Spacer(),
                          TextButton(onPressed: (){}, child: Text("Edit"  ,style:  TextStyle(color: AppPallete.skyBlue , fontWeight: FontWeight.w600 ,fontSize: width*0.04),))
                        ],
                      ) ,
                      SizedBox(height: width*0.03,) ,
                      ListView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: proaddserviceController.services.length,
                          itemBuilder: (context , index){
                            final data = proaddserviceController.services[index];
                            return Serviceofferproprofile(name: data.title, rs: data.price);

                      })

                    ],
                  ),
                  SizedBox(height: width*0.03,) ,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Certifications & Safety",style:TextStyle(color : AppPallete.black , fontWeight: FontWeight.bold,fontSize: width*0.04) ),
                      SizedBox(height: width*0.03,),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
                          boxShadow: [BoxShadow(
                            color: AppPallete.black.withOpacity(0.03)
                          )]
                        ),
                        child: Padding(
                          padding:  EdgeInsets.all(width*0.02),
                          child: Column(
                            children: [
                              Padding(
                                padding:  EdgeInsets.all(width*0.02),
                                child: Row(
                                  children: [
                                    Icon(Icons.verified_user,color: AppPallete.green,size: width*0.04,),
                                    SizedBox(width: width*0.03,),
                                    Expanded(child: Text("Verified background check",overflow: TextOverflow.ellipsis,style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.w500 , fontSize: width*0.04),)),
                                    SizedBox(width: width * 0.02), // Added small gap before status
                                    Container(
                                      decoration: BoxDecoration(color: AppPallete.lightGreen ,borderRadius: BorderRadiusGeometry.circular(width*0.03)),
                                      child: Text("Active",style: TextStyle(color: AppPallete.green,fontSize: width*0.03 , fontWeight: FontWeight.bold),),
                                    )
                                  ],
                                ),
                              ),
                              Divider(thickness: width*0.005,color: AppPallete.black , endIndent: width*0.02 ,indent: width*0.02,),
                              Padding(
                                padding:  EdgeInsets.all(width*0.02),
                                child: Row(
                                  children: [
                                    Icon(Icons.shopping_bag_outlined,color: AppPallete.green,size: width*0.05,),
                                    SizedBox(width: width*0.03,),
                                    Expanded(child: Text(proProfileController.ProData.value!.certification ?? "",overflow: TextOverflow.ellipsis, style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.w500 , fontSize: width*0.04),)),
                                    SizedBox(width: width * 0.02), // Added small gap
                                    Container(
                                      decoration: BoxDecoration(color: AppPallete.lightGreen ,borderRadius: BorderRadiusGeometry.circular(width*0.03)),
                                      child: Icon(Icons.check, color: AppPallete.green , size: width*0.05 ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: width*0.03,),
                  Betterbutton(extPad: width*0.03,
                      fs: width*0.04,
                      onPressed: (){
                        proProfileController.getProLogOut();
                        Get.offAllNamed(RouteName.getauthcheckPage());

                      }, h: width*0.15,
                      pad: width*0.03,
                      ele: width*0.03,
                      br: width*0.03,
                      name: "LOG OUT",
                      backgroundColor: AppPallete.black,
                      foregroundColor: AppPallete.white ,
                    w: width,
                    iconData: Icons.logout_rounded,
                    iconColor: AppPallete.white,

                  )

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
