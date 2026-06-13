import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
class Searchfield extends StatelessWidget {
  final TextEditingController SearchControllerProviderList;
  final String hintText;

  const Searchfield({super.key, required this.SearchControllerProviderList, required this.hintText});

  @override
  Widget build(BuildContext context) {
    double width= MediaQuery.of(context).size.width;
    return TextField(
      controller: SearchControllerProviderList,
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
    );
  }
}
