import 'package:fixora/features/customer/controller/CustServiceController.dart';
import 'package:fixora/features/customer/controller/SearchControllerCust.dart';
import 'package:fixora/features/customer/controller/custHomeController.dart';
import 'package:fixora/features/customer/screens/widgets/CustPrciderListWidget/CustprovListCard.dart';
import 'package:fixora/features/customer/screens/widgets/CustPrciderListWidget/filterscontainer.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fixora/features/customer/screens/widgets/CustPrciderListWidget/SearchField.dart';
import 'package:get/get.dart';
class Custproviderlist extends StatelessWidget {
  final Custservicecontroller custservicecontroller = Get.find<Custservicecontroller>();
  final SearchControllerCust searchControllerCust = Get.put(SearchControllerCust());
  final CustHomeController custHomeController = Get.find<CustHomeController>();
  Custproviderlist({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        leading: Get.key.currentState?.canPop() == true ? IconButton(
        color: AppPallete.white,
            alignment: Alignment.center,
            focusColor: AppPallete.accentSoft,
            onPressed: ()async{
          Get.offAllNamed(RouteName.custbottomnavPage);
          await custservicecontroller.loadAllServiceData();
        }, icon: Icon(CupertinoIcons.back , size: width*0.04,color: AppPallete.black,)) : null,
        title: Row(
          children: [
            Padding(
              padding:  EdgeInsets.only(left: width*0.03),
              child: Obx(()=>
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(custservicecontroller.appBarTitle.value , style: GoogleFonts.sora(fontWeight: FontWeight.bold , fontSize: width*0.04 , color: AppPallete.black),) ,
                      Text(custservicecontroller.appBarSubTitle.value ,style: TextStyle(color: AppPallete.textHint , fontSize: width*0.03, fontWeight: FontWeight.w500),)
                    ],
                  ),
              ),
            ),
            Spacer(),
            Icon(Icons.sort_outlined , size: width*0.04 ,color: AppPallete.black,) ,
            SizedBox(width: width*0.02,) ,
            Container(
              decoration: BoxDecoration(
                color: AppPallete.white,
                borderRadius: BorderRadius.circular(width*0.01),
              ),
              child: Icon(Icons.home_repair_service_outlined, size: width*0.03,color: AppPallete.black,),
            )
          ],
        ),
      ),
      body:Obx(()=> custservicecontroller.isServicesLoaded.value ? Center(child: CircularProgressIndicator(),): SingleChildScrollView(
        child: Padding(
            padding:  EdgeInsets.all(width*0.03),
            child: Column(
              children: [
                Searchfield(
                    onSubmitted: (value)async{
                      await custservicecontroller.loadServiceDataBySearch(searchControllerCust.searchFieldListController.text.trim());
                      if(searchControllerCust.searchFieldListController.text.isNotEmpty) {
                        Get.toNamed(RouteName.custproviderlistPage);
                      }else{
                        return;
                      }

                    },
                    hintText: "Search By Name or Location") ,
                SizedBox(height: width*0.04,) ,
                Row(
                  children: [
                    Text("Browse by category" ,style: GoogleFonts.sora(fontSize: width*0.04 , fontWeight: FontWeight.bold , color: AppPallete.black),) ,
                    Spacer(),
                    Text("View All Filters" ,style: TextStyle(color: AppPallete.skyBlue , fontWeight: FontWeight.bold , fontSize: width*0.03),),
                  ],
                ),
                SizedBox(height: width*0.02,) ,
                SizedBox(
                  height: width*0.2,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Filterscontainer(name: "Top Rated", onPressed: (){}),
                        Filterscontainer(name: "Mumbai", onPressed: (){}),
                        Filterscontainer(name: "400-1000", onPressed: (){}),
                        Filterscontainer(name: "Rating 4.5+", onPressed: (){}),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: width*0.02,) ,
                Custprovlistcard()

              ],
            )
        ),
      ),
      ),
    );
  }
}
