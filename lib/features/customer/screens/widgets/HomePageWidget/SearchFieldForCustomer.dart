import 'package:fixora/features/customer/controller/CustServiceController.dart';
import 'package:fixora/features/customer/controller/SearchControllerCust.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/inputfield.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class Searchfieldforcustomer extends StatelessWidget {
  final String location;
  final Function(String)? onSubmitted;
  final SearchControllerCust searchControllerCust = Get.find<SearchControllerCust>();
   Searchfieldforcustomer({super.key , required this.location  , required this.onSubmitted});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width,
      child: Card(
        elevation: width*0.02,
        color: AppPallete.white,
        shadowColor: AppPallete.textHint.withOpacity(0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(width*0.03),
        ),
        child: Padding(
          padding:  EdgeInsets.all(width*0.015),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  width: width*0.4,
                  decoration: BoxDecoration(
                    color: AppPallete.textHint.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(width*0.03) ,
                  ),
                  child: Padding(
                    padding:  EdgeInsets.all(width*0.01),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.location_on_outlined , size: width*0.05,color: AppPallete.black,),
                        Text(location, style: TextStyle(color: AppPallete.black,fontSize: width*0.03 ,fontWeight: FontWeight.w600),)
                      ],
                    ),
                  ),

                ),
              ),
              SizedBox(width: width*0.03,) ,

              Inputfield(controller:searchControllerCust.SearchFieldController,
                  wi: width*0.5,
                  onfieldSubmitted: onSubmitted,
                  iconData: Icons.search,
                  hintText: "Search Services")

            ],
          ),
        ),
      ),
    );
  }
}
