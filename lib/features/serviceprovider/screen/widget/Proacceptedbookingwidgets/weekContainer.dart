import 'package:fixora/features/serviceprovider/controller/proBookingController.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
class Weekcontainer extends StatelessWidget {
  final String weekday;
  final String date;
  final VoidCallback onPressed;
  final bool isSelectedDate;
  Weekcontainer({super.key  , required this.isSelectedDate, required this.onPressed, required this.weekday  , required this.date});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return
      GestureDetector(
        onTap: onPressed,
        child: Container(
          width: width * 0.2,
          height: width * 0.2,
              decoration: BoxDecoration(
                color: isSelectedDate ? AppPallete.royalBlue.withOpacity(0.8): AppPallete.white,
                border: Border.all(color: AppPallete.black, width: width*0.002) ,
                borderRadius: BorderRadiusGeometry.circular(width*0.04)
              ),
              child:
                 Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(weekday ,overflow: TextOverflow.ellipsis ,softWrap: true, style: TextStyle(color:isSelectedDate ? AppPallete.white: AppPallete.black  , fontSize: width*0.04, fontWeight: FontWeight.w600),) ,
                    SizedBox(height: width*0.02,)  ,
                    Text(date , overflow: TextOverflow.ellipsis , softWrap: true , style: GoogleFonts.sora(color:isSelectedDate? AppPallete.white: AppPallete.black , fontWeight: FontWeight.w900 , fontSize: width*0.06),)

                  ],

              ),

                 ),

    );
  }
}
