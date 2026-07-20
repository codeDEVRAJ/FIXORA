import 'package:fixora/features/customer/controller/SearchControllerCust.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class Searchfield extends StatelessWidget {
  final SearchControllerCust searchControllerCust = Get.find<SearchControllerCust>();
  final String hintText;
  final Function(String?) onSubmitted;

   Searchfield({super.key , required this.onSubmitted, required this.hintText});

  @override
  Widget build(BuildContext context) {
    double width= MediaQuery.of(context).size.width;
    return TextField(
      controller: searchControllerCust.searchFieldListController,
      textAlign: TextAlign.start,
      style: TextStyle(color: AppPallete.black, fontWeight: FontWeight.w600, fontSize: width*0.04),
      autocorrect:true,
      decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: AppPallete.textHint , fontSize: width*0.04 , fontWeight: FontWeight.w600),
          prefixIcon: Icon(Icons.search,size: width*0.04,color: AppPallete.textHint,),
          filled: true,
          fillColor: AppPallete.offWhite,
          contentPadding: EdgeInsets.all(width*0.03 ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: AppPallete.black.withOpacity(0.2),
                width: width*0.005
            ),
            borderRadius: BorderRadius.circular(width*0.03),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(width*0.03),
            borderSide: BorderSide(
                color: AppPallete.black.withOpacity(0.2),
                width: width*0.005
            ),

          )
      ),
      onSubmitted: onSubmitted,
    );
  }
}
