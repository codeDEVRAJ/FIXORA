import 'package:fixora/features/customer/controller/CustBookingController.dart';
import 'package:fixora/features/serviceprovider/controller/proBookingController.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class Bookingtimeline extends StatelessWidget {
  final String title;
  final String subTitle;
  final bool current;
  final bool completed;
  final bool last;
   Bookingtimeline({super.key , required this.title , required this.subTitle , required this.current , required this.completed , required this.last});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Column(
            children: [


                 Container(
                  height: width*0.08,
                  width: width*0.08,
                  decoration: BoxDecoration(
                    color: current ? AppPallete.deepPurple : completed? AppPallete.white :AppPallete.white,
                    border: Border.all(
                      color: current ? AppPallete.deepPurple : AppPallete.gray , width: width*0.03 ,
                    ),
                    shape: BoxShape.circle
                  ),
                  child: current ? Center(
                    child: CircleAvatar(
                      radius: width*0.04,
                      backgroundColor: AppPallete.white,
                    ),
                  ): completed ? Icon(Icons.check , size: width*0.03,) :CircleAvatar(radius: width*0.04 ,backgroundColor: AppPallete.black,)

                ),

              if(!last)
                Expanded(child: Container(width: width*0.03 ,color: AppPallete.gray.withOpacity(0.3),))
            ],
          ) ,
          SizedBox(height: width*0.05,) ,
          Expanded(child: Padding(padding: EdgeInsets.only(bottom: width*0.04),
          child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title , style: TextStyle(color: current|| completed? AppPallete.black : AppPallete.gray , fontSize: width*0.03, fontWeight: FontWeight.bold),)  ,
                Text(subTitle , style: TextStyle(color: AppPallete.gray , fontWeight: FontWeight.w500 , fontSize: width*0.02)
                )
              ],
            ),

          ))

        ],
      ),
    );
  }
}
