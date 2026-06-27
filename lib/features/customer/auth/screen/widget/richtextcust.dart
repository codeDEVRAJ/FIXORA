import 'package:fixora/config/type_def.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/gestures.dart';
import 'package:google_fonts/google_fonts.dart';
class Richtextcust extends StatelessWidget {
  final String firstLine;
  final String nav;
  final VoidCallback onPressed;
  final String? lastLine;
  const Richtextcust({super.key  ,  this.lastLine, required this.firstLine , required this.nav,required this.onPressed });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Expanded(
      child: RichText(
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        text: TextSpan(
        text: firstLine , style: GoogleFonts.poppins(color: AppPallete.textHint , fontWeight: FontWeight.w400 , fontSize: width*0.03) ,
        children: [

          TextSpan(
          text: nav , style : GoogleFonts.poppins(
              color: AppPallete.primaryDark ,
              fontSize: width*0.03,
              fontWeight: FontWeight.w400),
            recognizer: TapGestureRecognizer()..
            onTap = onPressed
          ) ,
          TextSpan(
            text: lastLine , style: GoogleFonts.poppins(
            color: AppPallete.textHint ,
            fontWeight: FontWeight.w400 ,
            fontSize: width*0.03
          )
          )
          ]
      ) , softWrap: true,),
    );
  }
}
