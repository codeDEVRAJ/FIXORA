import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Acceptedornotcard extends StatelessWidget {
  final String id;
  final String serv_title;
  final String accepted_or_not;
  final String date;
  final String time;


  const Acceptedornotcard({super.key , required this.id , required this.time , required this.date , required this.serv_title , required this.accepted_or_not});

  @override
  Widget build(BuildContext context) {
    double width  = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width,
      child: Card(
        elevation: width*0.02,
        color: AppPallete.lightBlue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(width*0.04)
        ),
        shadowColor: AppPallete.gray.withOpacity(0.2),
        child: Padding(
          padding:  EdgeInsets.all(width*0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(serv_title,style: GoogleFonts.sora(color: AppPallete.royalBlue , fontSize: width*0.05 , fontWeight: FontWeight.bold),),

                  SizedBox(height: width*0.02,) ,

                      Row(
                        children: [
                          Icon(Icons.calendar_month_outlined , size: width*0.04 ,color: AppPallete.royalBlue,) ,
                          Text(date , style: TextStyle(color: AppPallete.gray , fontWeight: FontWeight.w600, fontSize: width*0.03),) ,
                          SizedBox(width: width*0.02,) ,
                          Text(time , style: TextStyle(color: AppPallete.gray , fontSize: width*0.03 , fontWeight: FontWeight.w600),)
                        ],
                      ) ,

                    ],
                  ) ,
                  Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      color:AppPallete.cyanAccent.withOpacity(0.8) ,
                      borderRadius: BorderRadiusGeometry.circular(width*0.04)
                    ),
                    child: Padding(
                      padding:  EdgeInsets.all(width*0.02),
                      child: Padding(
                        padding:  EdgeInsets.symmetric(horizontal: width*0.02),
                        child: Text(accepted_or_not , style: TextStyle(color: AppPallete.white , fontWeight: FontWeight.bold , fontSize: width*0.04),),
                      ),
                    ),

                  )

                ],
              ) ,
              SizedBox(height: width*0.03,),
              Row(
                children: [
                  Icon(Icons.info_outline , size: width*0.04 ,color: AppPallete.royalBlue,) ,
                  SizedBox(width: width*0.02,),
                  Text("Provider is scheduled to arrive within the window" ,softWrap: true ,overflow: TextOverflow.ellipsis, maxLines: 2, style: TextStyle(color: AppPallete.cyan , fontWeight: FontWeight.w600, fontSize: width*0.03),) ,
                  SizedBox(width: width*0.02,) ,
                ],
              ) ,
            ],
          ),
        ),
      ),
    );
  }
}
