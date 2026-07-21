import 'dart:math';

import 'package:fixora/features/customer/controller/CustProfileController.dart';
import 'package:fixora/features/customer/controller/CustServiceController.dart';
import 'package:fixora/features/customer/controller/SearchControllerCust.dart';
import 'package:fixora/features/customer/controller/custHomeController.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/RecommendedForYouHome.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/SearchFieldForCustomer.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/categoriesBox.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/centerCardFindPro.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/topratedpro_cust_home.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
class Custhome extends StatelessWidget {
   Custhome({super.key});
   final CustHomeController custHomeController = Get.find<CustHomeController>();
  final CustProfileController custProfileController = Get.put(CustProfileController());
  final Custservicecontroller custservicecontroller = Get.put(Custservicecontroller());
  final SearchControllerCust searchControllerCust = Get.put(SearchControllerCust());
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double width= MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Padding(
          padding:  EdgeInsets.only(left: width*0.02, right: width*0.02),
          child: Obx(()=>
            custProfileController.isProfilLoaded.value ?Center(
              child:Container(),
            )  :  Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                InkWell(
                  onTap: (){
                    custHomeController.myIndex.value =3;
                  },
                  child: CircleAvatar(
                    backgroundColor: AppPallete.orange,
                    radius: width*0.05,
                    backgroundImage: custProfileController.CustData.value!.photolink != null && custProfileController.CustData.value!.photolink.isNotEmpty ?NetworkImage(custProfileController.CustData.value!.photolink) : NetworkImage("https://tse1.explicit.bing.net/th/id/OIP.tcEjr6Iaj5yoh2by2XB2LQHaHa?rs=1&pid=ImgDetMain&o=7&rm=3"),
                  ),
                ),
                SizedBox(width: width*0.02,),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("WELCOME BACK" ,style: TextStyle(color: AppPallete.textSecondary, fontSize: width*0.03 ,fontWeight: FontWeight.w700),),
                      SizedBox(height: width*0.01,),
                      Text("Hi , ${custProfileController.CustData.value!.name ?? ""}! 👏",style: GoogleFonts.sora(color: AppPallete.black, fontWeight: FontWeight.w900 , fontSize: width*0.04),)
                    ],
                  ),

                Spacer(),

                    Padding(
                      padding:  EdgeInsets.only(right: width*0.04),
                      child: InkWell(
                       onTap: (){ custHomeController.myIndex.value = 2;},
                        child: CircleAvatar(
                          backgroundColor: AppPallete.white,
                          radius: width*0.05,
                          child: Icon(Icons.notifications_outlined , size: width*0.04,color: AppPallete.black,),
                        ),
                      ),
                    ),
                    SizedBox(width: width*0.02,),
                    Padding(
                      padding:  EdgeInsets.only(right: width*0.04),
                      child: InkWell(
                        onTap: (){
                          custHomeController.myIndex.value = 1;
                        },
                        child: CircleAvatar(
                          backgroundColor: AppPallete.white,
                          radius: width*0.05,
                          child: Icon(Icons.home_repair_service_outlined ,size: width*0.03,color: AppPallete.black,),
                        ),
                      ),
                    )
                ]),
          ),
        )
      ),
      body:  SingleChildScrollView(

        child: LayoutBuilder(builder: (BuildContext context , BoxConstraints constraint){
          return Center(
            child: Padding(
              padding:  EdgeInsets.all(width*0.03),
              child: Obx(()=>
                 custProfileController.isProfilLoaded.value ? Center(child: CircularProgressIndicator(),):Column(
                  children: [

                       Searchfieldforcustomer(
                        location: custProfileController.CustData.value!.city ?? "",
                        onSubmitted: (value)async{
                          await custservicecontroller.loadServiceDataBySearch(searchControllerCust.SearchFieldController.text.trim());
                          if(searchControllerCust.SearchFieldController.text.isNotEmpty) {
                            Get.toNamed(RouteName.custproviderlistPage);
                          }else{
                            return;
                          }
                        },
                    ),
                    SizedBox(height: width*0.03,) ,
                    Container(
                      child:Column(
                        children: [
                          Row(
                            children: [
                              Text("All Categories" ,style: GoogleFonts.sora(color: Colors.black , fontWeight: FontWeight.bold , fontSize: width*0.04),) ,
                              Spacer(),
                              Text("See All",style: TextStyle(color: Colors.black , fontSize: width*0.03 , fontWeight: FontWeight.w700),),

                            ],
                          ),
                          SizedBox(height: width*0.02,) ,
                          SizedBox(
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  Categoriesbox(iconData: Icons.format_paint_outlined,
                                      foregroundColor: AppPallete.black,
                                      backGroundColor: AppPallete.lightBlue,
                                      category: "painting",
                                      name: "Painting"),
                                  Categoriesbox(iconData: Icons.cleaning_services_sharp,
                                      foregroundColor: AppPallete.black,
                                      backGroundColor: AppPallete.lightBlue,
                                      category: "cleaning",
                                      name: "Cleaning") ,
                                  Categoriesbox(iconData: Icons.engineering_outlined,
                                      foregroundColor: AppPallete.black,
                                      backGroundColor: AppPallete.lightBlue,
                                      category: "mechanic",
                                      name: "Mechanic") ,
                                  Categoriesbox(iconData: Icons.water_drop_outlined,
                                      foregroundColor: AppPallete.black,
                                      backGroundColor: AppPallete.lightBlue,
                                      category: "plumbing",
                                      name: "Plumbing"),
                                  Categoriesbox(iconData: Icons.music_video_sharp,
                                      foregroundColor: AppPallete.black,
                                      backGroundColor: AppPallete.lightBlue,
                                      category: "events",
                                      name: "Events") ,
                                  Categoriesbox(iconData: Icons.spa_outlined,
                                      foregroundColor: AppPallete.black,
                                      backGroundColor: AppPallete.lightBlue,
                                      category: "spa",
                                      name: "Spa"),
                                  Categoriesbox(iconData: Icons.cut_outlined,
                                      foregroundColor: AppPallete.black,
                                      backGroundColor: AppPallete.lightBlue,
                                      category: "salon",
                                      name: "Salon") ,
                                  Categoriesbox(iconData: CupertinoIcons.tree,
                                      foregroundColor: AppPallete.black,
                                      backGroundColor: AppPallete.lightBlue,
                                      category: "gardening",
                                      name: "Gardening"),


                                ],
                              ),
                            ),
                          ) ,
                          SizedBox(height : width*0.03) ,
                          Centercardfindpro(onPressed: (){
                            custHomeController.myIndex.value = 1;
                          },) ,
                          SizedBox(height: width*0.03,) ,
                          Column(
                            children: [
                              Row(
                                children: [
                                  Text("Top Rated Services" ,style: GoogleFonts.sora(color: AppPallete.black , fontSize: width*0.04, fontWeight: FontWeight.w900),) ,
                                  Spacer(),
                                  TextButton(onPressed: (){
                                    custHomeController.myIndex.value = 1;
                                  }, child: Text("View All >" , style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.w600 , fontSize: width*0.03),)) ,
                                  SizedBox(height: width*0.03,)
                                ],
                              ),

                              SizedBox(
                                height: width*0.38,

                                      child: ListView.builder(
                                          itemCount: min(custservicecontroller.servicesList.length , 4),
                                          shrinkWrap: true,
                                          scrollDirection: Axis.horizontal,
                                          itemBuilder: (context , index){
                                            final shuffledList = List.of(custservicecontroller.servicesList)..shuffle();
                                            final ProviderListsec = shuffledList[index];
                                            return
                                              TopratedproCustHome(name: ProviderListsec.Provider?['name'] ?? "issue" ,
                                                  description: ProviderListsec.desc?? "issue",
                                                  photoUrl: ProviderListsec.Provider?['photolink'] ?? "issue",
                                                  work: ProviderListsec.title?? "issue",
                                                price : ProviderListsec.price ?? "00", onPressed: () {
                                                print(ProviderListsec.id);
                                                Get.toNamed(RouteName.custBookingPage , arguments: ProviderListsec);
                                                } ,

                                              );
                                          }
                                      ),

                              )
                            ],
                          ) ,
                          SizedBox(height: width*0.03,) ,
                          Column(
                            children: [

                              Row(children: [
                                Text("Recommended for you" ,style: GoogleFonts.sora(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: width
                                *0.04),) ,
                                Spacer(),
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppPallete.textHint.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(width*0.03)
                                  ),
                                  child : Padding(
                                    padding:  EdgeInsets.all(width*0.015),
                                    child:  InkWell(
                                      onTap: (){
                                        custHomeController.myIndex.value = 1;
                                        },
                                      child: Text( "New Services" ,style : TextStyle(color : AppPallete.black , fontSize: width
                                      *0.02 , fontWeight: FontWeight.w600)),
                                    ) ,
                                  )
                                ) ,

                              ],),
                              SizedBox(height: width*0.02,),
                              Recommendedforyouhome()
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        }),
      )
    );
  }
}
