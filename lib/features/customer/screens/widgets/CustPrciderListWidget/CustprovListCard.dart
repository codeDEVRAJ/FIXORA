import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Custprovlistcard extends StatelessWidget {
  final String name ;
  final String photolink;
  final String ratings;
  final String totalReviews;
  final String description;
  final String location;
  final String work;
  const Custprovlistcard({super.key ,required this.name , required this.location , required this.photolink , required this.description , required this.work , required this.ratings , required this.totalReviews});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      child: Card(
        elevation: width*0.04,
        color: AppPallete.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(width*0.03) ,
        ),
        shadowColor: AppPallete.black.withOpacity(0.4),
        child: Padding(
          padding:  EdgeInsets.all(width*0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Stack(
                  children: [ CircleAvatar(
                    radius: width*0.05,
                    backgroundImage: NetworkImage("url"), //ignore this we will add this later
                  ),
                    Positioned(
                      right: 0,
                        bottom: 0,
                        child: Icon(Icons.safety_check , color: AppPallete.green , size: width*0.03,)) ,
          ]
                ),

                SizedBox(width: width*0.03,) ,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: GoogleFonts.sora(fontWeight: FontWeight.bold , fontSize: width*0.04 , color: AppPallete.black),),

                SizedBox(height: width*0.02,),
                    Text("${ratings} (${totalReviews})" ,style: TextStyle(color: AppPallete.black,fontSize: width*0.03, fontWeight: FontWeight.w500),)

                  ],
                ) ,
                Spacer(),
                CircleAvatar(
                  child: IconButton(onPressed: (){},
                      icon: Icon(Icons.call , color: AppPallete.royalBlue,size: width*0.03,)),
                )

              ],
            ),
            SizedBox(height: width*0.02,) ,
            Text(work, style: GoogleFonts.sora(fontWeight: FontWeight.bold , fontSize: width*0.08 , color: AppPallete.black),) ,
            SizedBox(height: width*0.01,),
            Text(description , style: TextStyle(fontSize: width*0.03 ,fontWeight: FontWeight.w600 ,color: AppPallete.textHint),) ,
            SizedBox(height: width*0.01,) ,
            Text(location,style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.w600 , fontSize: width*0.03),) ,
            SizedBox(height: width*0.02,),
            Betterbutton(fs: width*0.03,

                extPad:width*0.02,
                onPressed: (){},
                h: width*0.1,
                pad: width*0.03,
                ele: width*0.03,
                br: width*0.03,
                name: "Book Now",
                backgroundColor: AppPallete.black
                , foregroundColor: AppPallete.white, w: width)


          ],),
        ),
      ),
    );
  }
}
