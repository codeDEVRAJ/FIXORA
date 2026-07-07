import 'package:fixora/theme/AppPallete.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
class Paymentbuttons extends StatelessWidget {
  final IconData iconData;
  final String? iconText;
  final String methodName;
  final Color iconColor;
  final Color cardColor;
  final String desc;
  final VoidCallback onPressed;
  const Paymentbuttons({super.key, required this.onPressed ,required this.cardColor , required this.iconColor , this.iconText , required this.iconData , required this.desc , required this.methodName});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width*0.45,
      child: GestureDetector(
        onTap: onPressed,
        child: Card(
          color: cardColor,
          elevation: width*0.03,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(width*0.03) ,
          ),
          shadowColor: AppPallete.gray.withOpacity(0.02),
          margin: EdgeInsets.all(width*0.02),
          child: Padding(
            padding:  EdgeInsets.all(width*0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
              Row(
                children: [
                  Icon(iconData , size: width*0.06,color: iconColor,) ,
                 const Spacer() ,
                  if (iconText != null)
                    Text(
                      iconText!,
                      style: GoogleFonts.sora(
                        color: AppPallete.black,
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.03,
                      ),
                    ),
                ],
              ),
                SizedBox(height: width*0.02,) ,
                Text(methodName , style: GoogleFonts.poppins(color:  AppPallete.black , fontSize: width*0.05 , fontWeight: FontWeight.w600),) ,
                SizedBox(height: width*0.04,) ,
                Text(desc , style: TextStyle(color: AppPallete.gray , fontWeight: FontWeight.w500 , fontSize: width*0.03),)
            ],),
          ),
        ),
      ),
    );
  }
}
