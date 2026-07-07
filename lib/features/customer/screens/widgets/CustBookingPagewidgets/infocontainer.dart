import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Infocontainer extends StatelessWidget {
  final IconData iconData;
  final String name;
  final String? content;
  final double wd;
  const Infocontainer({super.key , required this.wd , required this.iconData , required this.name , this.content});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.fromLTRB(width*0.03 , width*0.05 , width*0.03 , width*0.01),
      child: SizedBox(
        width: wd,

        child: Row(
          children: [
           Icon(iconData , size: width*0.06,color: AppPallete.cyanAccent,) ,
            SizedBox(width: width*0.03,)  ,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name ,style: GoogleFonts.sora(color: AppPallete.gray , fontSize: width*0.035 , fontWeight: FontWeight.w600),) ,
                SizedBox(
                  height: width*0.01,
                ) ,
                Text(content ?? "" ,style: GoogleFonts.poppins(color: AppPallete.black.withOpacity(0.8),fontWeight: FontWeight.w600,fontSize: width*0.04), maxLines: 2 ,overflow: TextOverflow.ellipsis,) ,

              ],
            )
          ],
        ),
      ),
    );
  }
}
