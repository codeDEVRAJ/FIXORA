import 'package:fixora/features/customer/controller/CustServiceController.dart';
import 'package:fixora/features/customer/controller/custHomeController.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class Categoriesbox extends StatelessWidget {
  final IconData iconData;
  final String name;
  final Color foregroundColor;
  final Color backGroundColor;
  final String category;
  final Custservicecontroller custservicecontroller = Get.find<Custservicecontroller>();
  final CustHomeController custHomeController =Get.find<CustHomeController>();
   Categoriesbox({super.key , required this.foregroundColor , required this.backGroundColor, required this.iconData , required this.category , required this.name});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.all(width*0.01),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          InkWell(
            onTap: ()async{
              await custservicecontroller.loadServiceDataByCategory(category);
              Get.toNamed(RouteName.custproviderlistPage);
            },
            child: Card(
              elevation: width*0.02,
              color: backGroundColor,
              shadowColor: AppPallete.textHint.withOpacity(0.4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(width*0.04) ,
              ),
              child: Padding(
                padding:  EdgeInsets.all(width*0.04),
                child: Icon(iconData, size: width*0.05,color: Colors.black,),
              ),

            ),
          ),
          SizedBox(height: width*0.03,) ,
          Text(name , style: TextStyle(color: foregroundColor , fontWeight: FontWeight.w500 , fontSize:width*0.03 ),)
        ],
      ),
    );
  }
}
