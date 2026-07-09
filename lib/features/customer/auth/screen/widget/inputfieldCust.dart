import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';
import 'package:fixora/config/type_def.dart';
class Inputfieldcust extends StatelessWidget {
  final TextEditingController controller;
  final String nameInputField ;
  final String hintText;

  final  ValidatorCallBack validatorCallBack;
  final bool isObsecure;
  final IconData? iconData;

  Inputfieldcust({super.key , required this.validatorCallBack , required this.hintText , required this.nameInputField , this.iconData  , this.isObsecure = false, required this.controller});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.only(top: width*0.02),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [

          Text(nameInputField , style: TextStyle(color: AppPallete.black , fontSize: width*0.04 , fontWeight: FontWeight.w600 ),) ,
          SizedBox(height: width*0.02,),
          TextFormField(
            style: TextStyle(
              color: AppPallete.textPrimary ,
              fontWeight: FontWeight.w700,
              fontSize: width*0.04 ,
            ),
            controller: controller,
            validator: validatorCallBack,
            obscureText: isObsecure,
            decoration: InputDecoration(
              prefixIcon: Icon(iconData , size: width*0.04 , color: AppPallete.primaryLight,) ,
              hintText: hintText,
              hintStyle: TextStyle(
                color: AppPallete.textHint ,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(width*0.03) ,
                borderSide: BorderSide(
                  color: AppPallete.borderColor,
                  width: width*0.001
                )
              ) ,
              filled: true,
              fillColor: AppPallete.white,
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: AppPallete.black ,
                  width: width*0.001
                )
              )
            )
          )
        ],
      ),
    );
  }
}
