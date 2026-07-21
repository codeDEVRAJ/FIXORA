import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Centercardfindpro extends StatelessWidget {
  final VoidCallback onPressed;
  const Centercardfindpro({super.key , required this.onPressed});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width,
      child: Card(
        elevation: width*0.03,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(width*0.02)
        ),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            SizedBox(
                height: width*0.60,
                width: width,
                child: Image(image: AssetImage("assets/custhomecard.png"), fit: BoxFit.cover,)),
            Container(
              color: AppPallete.black.withOpacity(0.02)
            ),
            Positioned(
                left: width*0.02,
                top: width*0.02,
                bottom: 0,

                child: Padding(
                  padding:  EdgeInsets.only(left: width*0.04 , top: width*0.04),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppPallete.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(width*0.03)
                        ),
                        child: Padding(
                          padding:  EdgeInsets.fromLTRB(width*0.03 , width*0.01 , width*0.03 , width*0.01 ),
                          child: Text("Special Offer" ,style: GoogleFonts.poppins(color: AppPallete.white, fontSize: width*0.03 , fontWeight: FontWeight.w600),),
                        ),

                      ), 
                      SizedBox(height: width*0.03,) ,
                     SizedBox(
                       width: width*0.6,
                          child: Text(
                            "Book top-rated Pros near you",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: width * 0.07,
                              color: AppPallete.white,
                            ),
                          ),
                        ) ,
                      SizedBox(height: width*0.02,) ,
                      Text("Verified Professional | Perfect Work" ,style: TextStyle(color: AppPallete.white , fontWeight: FontWeight.w600 , fontSize: width*0.03),),

                      SizedBox(height: width*0.03,),
                      SizedBox(
                        width: width*0.3,
                        child: ElevatedButton(onPressed: onPressed,
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(width*0.04) ,
                              ),
                              shadowColor: AppPallete.white.withOpacity(0.3),
                              elevation: width*0.03,backgroundColor: AppPallete.deepOrange.withOpacity(0.8)

                            ),
                            child: Text("Find Pros" , style: GoogleFonts.poppins(color: AppPallete.white ,fontSize: width*0.03 , fontWeight: FontWeight.bold),)),
                      )
                    ],
                  ),
                ))

          ],
        ),
      ),
    );
  }
}
