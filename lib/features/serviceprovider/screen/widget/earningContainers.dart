import 'package:fixora/theme/AppPallete.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
class Earningcontainers extends StatelessWidget {
  final String name;
  final String answer;
  const Earningcontainers({super.key , required this.name ,required this.answer });

  @override
  Widget build(BuildContext context) {
    double width  = MediaQuery.of(context).size.width;
    return Container(
      height: width*0.22,
      decoration: BoxDecoration(
        color: AppPallete.offWhite,
        borderRadius: BorderRadius.circular(width*0.03),
      ),
      child: Padding(padding: EdgeInsets.fromLTRB(width*0.04, width*0.02, width*0.04, width*0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name , style: TextStyle(color: AppPallete.black.withOpacity(0.5), fontSize: width*0.04, fontWeight: FontWeight.w600 ),),
            SizedBox(height: width*0.02,),
            Text(answer, style: GoogleFonts.sora
              (color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: width*0.06),),
          ],
        ),
      ),
    );
  }
}
