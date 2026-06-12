import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/features/customer/screens/widgets/custProfilewidget/AccountDetailsContainer.dart';
import 'package:fixora/features/customer/screens/widgets/custProfilewidget/preferncescontainer.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Custprofilepage extends StatelessWidget {
  const Custprofilepage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text("My Profile" , style: GoogleFonts.sora(color: AppPallete.black , fontSize: width*0.05,fontWeight: FontWeight.bold),) ,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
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
                              CircleAvatar(
                                  radius : mWidth*0.15,
                                  backgroundImage:  AssetImage("assets/custhomecard.png")),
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
                          Text("Devraj" ,style: GoogleFonts.sora(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: mWidth*0.05),) ,
                          SizedBox(height: mWidth*0.02,),
                          Text("Abc Building Def Chowk",style: TextStyle(color: AppPallete.black.withOpacity(0.6) , fontSize: mWidth*0.03 ,fontWeight: FontWeight.w500),softWrap: true,textAlign: TextAlign.center,overflow: TextOverflow.ellipsis,),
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
                                      Text("24", style: GoogleFonts.sora(color: AppPallete.black , fontSize: mWidth*0.05 , fontWeight: FontWeight.bold ),) ,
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
                                      Text("2", style: GoogleFonts.sora(color: AppPallete.black , fontSize: mWidth*0.05 , fontWeight: FontWeight.bold ),) ,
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
                                      Text("8", style: GoogleFonts.sora(color: AppPallete.black , fontSize: mWidth*0.05 , fontWeight: FontWeight.bold ),) ,
                                      SizedBox(height: mWidth*0.02,) ,
                                      Text("SAVED" , style: TextStyle(color: AppPallete.textHint, fontWeight:FontWeight.w600 , fontSize: mWidth*0.03),) ,
                                    ],
                                  ),
                                ),
                                SizedBox(width: mWidth*0.03,) ,
                                Container(
                                  height: mWidth*0.125,
                                  width: mWidth*0.005,
                                  color: AppPallete.black.withOpacity(0.2),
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
                              name: "Devraj",
                              iconData: Icons.person_outline,
                              cardname: "Full Name") ,
                          Accountdetailscontainer(onPressed: (){},
                              name: "4578985623",
                              iconData: Icons.person_outline,
                              cardname: "Phone Number"),
                          Accountdetailscontainer(onPressed: (){},
                              name: "randomdevraj@exampl.com",
                              iconData: Icons.person_outline,
                              cardname: "Email Address") ,
                          Accountdetailscontainer(onPressed: (){},
                              name: "City",
                              iconData: Icons.person_outline,
                              cardname: "Mumbai")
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
                              Text("Abc Chowk Def building 290 Room NO , asghdsdhsjdsajdhs ",overflow: TextOverflow.ellipsis, maxLines: 3, style: TextStyle(color: AppPallete.textHint , fontWeight: FontWeight.w600 , fontSize: width*0.03),) ,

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
                              onPressed: (){},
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
                      onPressed: (){},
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

    );
  }
}
