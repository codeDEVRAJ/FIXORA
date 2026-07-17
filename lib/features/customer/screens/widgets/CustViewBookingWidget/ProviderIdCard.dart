import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Provideridcard extends StatelessWidget {
  final String name;
  final String photolink;
  const Provideridcard({super.key, required this.name , required this.photolink});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
    child: Card(
      elevation: width*0.03,
      shadowColor: AppPallete.white.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(width*0.02)
      ),
      color: AppPallete.white,
      child: Padding(
        padding:  EdgeInsets.fromLTRB(width*0.02 , width*0.03 , width*0.01 , width*0.03),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: width*0.08,
                    backgroundImage: NetworkImage(photolink ??"https://th.bing.com/th/id/OIG2.ZbmWdRnKQ7R9DBw0WRmX?r=0&o=5&dpr=1.3&pid=ImgGn"),
                  ) ,
                  Positioned(
                      right: 0,
                      bottom: 0,
                      child: CircleAvatar(backgroundColor: AppPallete.green, radius: width*0.02,))
                ],
              ),
              SizedBox(width: width*0.02,) ,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name , style: GoogleFonts.poppins(color: AppPallete.black , fontWeight: FontWeight.w600 , fontSize: width*0.05),) ,
                  SizedBox(height: width*0.01,) ,
                  Text("124 jobs completed" ,style: TextStyle(color: AppPallete.gray , fontSize: width*0.035, fontWeight: FontWeight.w400),) ,
                ],
              ),
              Spacer(),

              Padding(
                padding:  EdgeInsets.all(width*0.02),

                  child: Betterbutton(extPad: 0,
                      fs: width*0.03,
                      onPressed: (){},
                      h: width*0.1,
                      pad: width*0.03,
                      ele: width*0.03,
                      br: width*0.03,
                      w: width*0.25,
                      name: "Call",
                      iconColor: AppPallete.black,
                      iconData: Icons.call_outlined,
                      backgroundColor: AppPallete.offWhite,
                      foregroundColor: AppPallete.black),
                ),

            ],) ,

          ],
        ),
      ),
    ),
    );
  }
}
