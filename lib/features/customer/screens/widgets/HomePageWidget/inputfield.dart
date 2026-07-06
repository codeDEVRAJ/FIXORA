import 'package:fixora/config/type_def.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
class Inputfield extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData iconData;
  final double wi;
  final ValidatorCallBack? validatorCallBack;
  final Function(String)? onfieldSubmitted;
  const Inputfield({super.key,this.onfieldSubmitted, this.validatorCallBack ,  required this.wi , required this.controller , required this.iconData, required this.hintText});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(

      width: wi,
      child: TextFormField(
        validator: validatorCallBack,
        controller: controller,
        onFieldSubmitted: onfieldSubmitted,
        style: TextStyle(
          fontWeight: FontWeight.w700 ,
          fontSize: width*0.04,
          color: Colors.black
        ),
        decoration: InputDecoration(

          hintText: hintText,
          hintStyle: TextStyle(
            color: AppPallete.textHint ,
            fontSize: width*0.04 ,
            fontWeight: FontWeight.w600
          ),
          fillColor: AppPallete.white,
          filled: true,
          enabledBorder: OutlineInputBorder(
            borderRadius:BorderRadius.circular(width*0.03),
            borderSide: BorderSide(
              color : AppPallete.black.withOpacity(0.3) ,
              width : width *0.005
            )
          ),
          prefixIcon: Icon(iconData , size: width*0.06 ,color: AppPallete.textHint,),
          focusedBorder: OutlineInputBorder(
              borderRadius:BorderRadius.circular(width*0.03),
            borderSide: BorderSide(
              color: AppPallete.black.withOpacity(0.5) ,
              width: width*0.001,
              strokeAlign: 1
            )
          )
        ),

      ),
    );
  }
}
