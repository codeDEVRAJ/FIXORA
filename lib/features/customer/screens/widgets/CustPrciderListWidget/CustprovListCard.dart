import 'package:fixora/features/customer/controller/CustServiceController.dart';
import 'package:fixora/features/customer/model/custservicemodel.dart';
import 'package:fixora/features/customer/screens/custBookingPage.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
class Custprovlistcard extends StatelessWidget {
  final Custservicecontroller custservicecontroller = Get.find<Custservicecontroller>();

   Custprovlistcard({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Obx((){
      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: custservicecontroller.servicesList.length,
         itemBuilder: (context  , index) {

        final serviceModel = custservicecontroller.servicesList[index];
           return
             Card(
               elevation: width * 0.04,
               color: AppPallete.white,
               shape: RoundedRectangleBorder(
                 borderRadius: BorderRadius.circular(width * 0.03),
               ),
               shadowColor: AppPallete.black.withOpacity(0.4),
               child: Padding(
                 padding: EdgeInsets.all(width * 0.04),
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [

                     Row(
                       mainAxisAlignment: MainAxisAlignment.start,
                       children: [
                         Stack(
                             children: [ CircleAvatar(
                               radius: width * 0.05,
                   backgroundImage: NetworkImage(
                       serviceModel.Provider?['photolink'] ?? "https://tse1.mm.bing.net/th/id/OIP.O-YsRFeIGoGOFl7t4cXTHQHaJ0?rs=1&pid=ImgDetMain&o=7&rm=3"), //ignore this we will add this later
                             ),
                               Positioned(
                                   right: 0,
                                   bottom: 0,
                                   child: Icon(
                                     Icons.safety_check,
                                     color: AppPallete.green,
                                     size: width * 0.03,)),
                             ]
                         ),

                         SizedBox(width: width * 0.03,),
                         Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Text(serviceModel.Provider?['name']  ?? "name", style: GoogleFonts.sora(
                                 fontWeight: FontWeight.bold,
                                 fontSize: width * 0.04,
                                 color: AppPallete.black),),

                             SizedBox(height: width * 0.02,),
                             Text("4.5 , (129 reviews) ", style: TextStyle(
                                 color: AppPallete.black,
                                 fontSize: width * 0.03,
                                 fontWeight: FontWeight.w500),)

                           ],
                         ),
                         Spacer(),
                         CircleAvatar(
                           child: IconButton(onPressed: () {},
                               icon: Icon(
                                 Icons.call, color: AppPallete.royalBlue,
                                 size: width * 0.03,)),
                         )

                       ],
                     ),
                     SizedBox(height: width * 0.02,),
                     Text(serviceModel.title ?? "Work",
                       style: GoogleFonts.sora(fontWeight: FontWeight.bold,
                           fontSize: width * 0.08,
                           color: AppPallete.black),),
                     SizedBox(height: width * 0.01,),
                     Text(serviceModel.desc ?? "Description", style: TextStyle(fontSize: width * 0.03,
                         fontWeight: FontWeight.w600,
                         color: AppPallete.textHint),),
                     SizedBox(height: width * 0.01,),
                     Text(serviceModel.operational_area, style: TextStyle(color: AppPallete.black,
                         fontWeight: FontWeight.w600,
                         fontSize: width * 0.03),),
                     SizedBox(height: width * 0.02,),
                     Betterbutton(fs: width * 0.03,

                         extPad: width * 0.02,
                         onPressed: () {

                           Get.to(()=> Custbookingpage() , arguments: serviceModel);
                         },
                         h: width * 0.1,
                         pad: width * 0.03,
                         ele: width * 0.03,
                         br: width * 0.03,
                         name: "Book Now",
                         backgroundColor: AppPallete.black,
                         foregroundColor: AppPallete.white,
                         w: width)


                   ],),
               ),
             );
         }
      );
    }
    );
  }
}
