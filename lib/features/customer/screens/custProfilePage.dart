import 'package:fixora/features/customer/controller/CustProfileController.dart';
import 'package:fixora/features/customer/controller/custHomeController.dart';
import 'package:fixora/features/customer/model/custProfileModel.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/features/customer/screens/widgets/custProfilewidget/AccountDetailsContainer.dart';
import 'package:fixora/features/customer/screens/widgets/custProfilewidget/preferncescontainer.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Custprofilepage extends StatelessWidget {
   Custprofilepage({super.key});
   final CustProfileController custProfileController = Get.find<CustProfileController>();
   final CustHomeController custHomeController = Get.find<CustHomeController>();
   @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text("My Profile" , style: GoogleFonts.sora(color: AppPallete.black , fontSize: width*0.05,fontWeight: FontWeight.bold),) ,
        centerTitle: true,
      ),
      body:Obx(()=>custProfileController.isProfilLoaded.value ? Center(child: CircularProgressIndicator(),) : SingleChildScrollView(
        child: Padding(   padding:  EdgeInsets.all(width*0.03),
          child: Column(
            children: [
         SizedBox(
                width: width,
                child: Card(
                  elevation: width*0.03,
                  color: AppPallete.white,
                  shadowColor: AppPallete.textHint.withOpacity(0.3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(width*0.03) ,
                  ),
                  child: LayoutBuilder(builder: (BuildContext context , BoxConstraints constraints){
                    double mWidth = constraints.maxWidth;
                    return Padding(
                      padding:  EdgeInsets.all(mWidth*0.03),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                      Stack(
                            children: [

                                 Obx(() {

                                   return CircleAvatar(
                                       radius: mWidth * 0.15,
                                       backgroundImage: custProfileController.CustData.value!.photolink != null &&
                                           custProfileController.CustData.value!.photolink.isNotEmpty
                                           ? NetworkImage(custProfileController.CustData.value!.photolink)
                                           :
                                       NetworkImage(
                                           "https://images.unsplash.com/photo-1499996860823-5214fcc65f8f?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8N3x8cmFuZG9tJTIwcGVyc29ufGVufDB8fDB8fHww")

                                   );
                                 }
                                 ),

                              Positioned(
                                  right :0,
                                  bottom : 0,

                                  child: CircleAvatar(
                                  backgroundColor : AppPallete.black,
                                  radius : mWidth*0.05,
                                  child:Icon(Icons.camera_alt_outlined , size: constraints.maxWidth*0.05, color: AppPallete.white,)))
                            ],
                            ) ,

                          SizedBox(height: mWidth*0.03,) ,
                          Text( custProfileController.CustData.value!.name ?? "" ,style: GoogleFonts.sora(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: mWidth*0.05),) ,
                          SizedBox(height: mWidth*0.02,),
                          Text(custProfileController.CustData.value!.address ?? "",style: TextStyle(color: AppPallete.black.withOpacity(0.6) , fontSize: mWidth*0.03 ,fontWeight: FontWeight.w500),softWrap: true,textAlign: TextAlign.center,),
                          SizedBox(height: mWidth*0.02,),
                          Divider(thickness: mWidth*0.004,color: AppPallete.black.withOpacity(0.2),endIndent: mWidth*0.02 , indent: mWidth*0.02,),
                          SizedBox(width: mWidth*0.02,) ,
                          Padding(
                            padding:  EdgeInsets.only(left: mWidth*0.04 , right: mWidth*0.04),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(   padding:  EdgeInsets.all(mWidth*0.03),
                                  child: Column(
                                    children: [
                                      Obx(()=> Text(custProfileController.totalBooking.value.toString(), style: GoogleFonts.sora(color: AppPallete.black , fontSize: mWidth*0.05 , fontWeight: FontWeight.bold ),)) ,
                                      SizedBox(height: mWidth*0.02,) ,
                                      Text("BOOKINGS" , style: TextStyle(color: AppPallete.textHint, fontWeight:FontWeight.w600 , fontSize: mWidth*0.03),) ,
                                    ],
                                  ),
                                ),
                                SizedBox(width: mWidth*0.03,) ,
                                Container(
                                  height: mWidth*0.125,
                                  width: mWidth*0.005,
                                  color: AppPallete.black.withOpacity(0.2),
                                ),
                                SizedBox(width: mWidth*0.02,),
                                Padding(
                                  padding:  EdgeInsets.all(mWidth*0.03),
                                  child: Column(
                                    children: [
                                      Text("0", style: GoogleFonts.sora(color: AppPallete.black , fontSize: mWidth*0.05 , fontWeight: FontWeight.bold ),) ,
                                      SizedBox(height: mWidth*0.02,) ,
                                      Text("REVIEWS" , style: TextStyle(color: AppPallete.textHint, fontWeight:FontWeight.w600 , fontSize: mWidth*0.03),) ,
                                    ],
                                  ),
                                ),
                                SizedBox(width: mWidth*0.03,) ,
                                Container(
                                  height: mWidth*0.125,
                                  width: mWidth*0.005,
                                  color: AppPallete.black.withOpacity(0.2),
                                ),
                                SizedBox(width: mWidth*0.02,),
                                Padding(
                                  padding:  EdgeInsets.all(mWidth*0.03),
                                  child: Column(
                                    children: [
                                      Text("0", style: GoogleFonts.sora(color: AppPallete.black , fontSize: mWidth*0.05 , fontWeight: FontWeight.bold ),) ,
                                      SizedBox(height: mWidth*0.02,) ,
                                      Text("SAVED" , style: TextStyle(color: AppPallete.textHint, fontWeight:FontWeight.w600 , fontSize: mWidth*0.03),) ,
                                    ],
                                  ),
                                ),

                              ],
                            ),
                          ),


                                      ]
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height: width*0.03,) ,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding( padding:  EdgeInsets.only(right: width*0.02),
                    child: Row(
                      children: [
                        Text("Account Details",style: GoogleFonts.sora(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: width*0.05),) ,
                        Spacer(),

                          Text("Edit", style: TextStyle(color: AppPallete.skyBlue , fontSize: width*0.04, fontWeight: FontWeight.bold),),

                      ],
                    ),
                  ),
                  SizedBox(height: width*0.02,) ,
                  Card(
                    elevation: width*0.03,
                    color: AppPallete.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(width*0.03)
                    ),
                    shadowColor: AppPallete.textHint.withOpacity(0.3),
                    child: LayoutBuilder(builder: (BuildContext context , BoxConstraints constraint){
                      double mWidth= constraint.maxWidth;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Accountdetailscontainer(onPressed: (){},
                              name: custProfileController.CustData.value!.name ?? "",
                              iconData: Icons.person_outline,
                              cardname: "Full Name") ,
                          Accountdetailscontainer(onPressed: (){},
                              name: custProfileController.CustData.value!.phone ?? "",
                              iconData: Icons.person_outline,
                              cardname: "Phone Number"),
                          Accountdetailscontainer(onPressed: (){},
                              name: custProfileController.CustData.value!.email ?? "",
                              iconData: Icons.person_outline,
                              cardname: "Email Address") ,
                          Accountdetailscontainer(onPressed: (){},
                              name: custProfileController.CustData.value!.city ?? "",
                              iconData: Icons.person_outline,
                              cardname: "City")
                        ],
                      );
                    }),
                  ) ,

                  SizedBox(height: width*0.03,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Saved Address" ,style: GoogleFonts.sora(color: AppPallete.black , fontWeight: FontWeight.bold, fontSize: width*0.05),) ,
                      SizedBox(height: width*0.02,) ,
                      Container(
                        width: width,
                        decoration: BoxDecoration(
                          color: AppPallete.lightBlue.withOpacity(0.4) ,
                          borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
                          boxShadow: [BoxShadow(
                            color: AppPallete.white,
                            spreadRadius: width*0.03,
                            blurRadius: width*0.01
                          )]
                        ),
                        child: Padding(
                          padding:  EdgeInsets.all(width*0.04),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Home" , style: TextStyle(color: AppPallete.black , fontSize: width*0.04 , fontWeight: FontWeight.bold),),
                              SizedBox(height: width*0.03,) ,
                              Text("${custProfileController.CustData.value!.address ?? ""} ${custProfileController.CustData.value!.pincode} ",overflow: TextOverflow.ellipsis, maxLines: 3, style: TextStyle(color: AppPallete.textHint , fontWeight: FontWeight.w600 , fontSize: width*0.03),) ,

                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: width*0.03,) ,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Padding( padding:  EdgeInsets.only(right: width*0.02),

                         child:   Text("Preferences & settings",style: GoogleFonts.sora(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: width*0.05),) ,

                      ),
                  Card(
                    elevation: width*0.03,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(width*0.03)
                    ),
                    shadowColor: AppPallete.textHint.withOpacity(0.3),
                    child: LayoutBuilder(builder: (BuildContext context , BoxConstraints constraint){
                      double mWidth= constraint.maxWidth;
                      return Column(
                        children: [
                          Preferncescontainer(iconData: Icons.notifications_none,
                              onPressed: (){
                            custHomeController.myIndex.value = 2;
                              },
                              name: "Notifications") ,
                          Preferncescontainer(iconData: Icons.help_outline,
                              onPressed: (){},
                              name: "Help & Support"),
                          Preferncescontainer(iconData: Icons.settings,
                              onPressed: (){},
                              name: "Settings"),
                        ],
                      );
                    }),
                  ) ,
                      ]) ,

                  SizedBox(height: width*0.03,) ,


                  Betterbutton(fs: width*0.03,

                      extPad:width*0.02,
                      onPressed: (){
                     custProfileController.GetCustLogOut();
                     Get.offAllNamed(RouteName.authcheckPage);
                      },
                      h: width*0.12,
                      pad: width*0.03,
                      ele: width*0.012,
                      br: width*0.03,
                      iconColor :AppPallete.coralRed,
                      name: "Logout from Fixora",
                      iconData : Icons.logout_outlined,
                      backgroundColor: AppPallete.accentSoft,
                      foregroundColor: Colors.redAccent,
                      w: width)


                  ],
              )

            ],
          ),
        )
      ),
      )

    );
  }
}
