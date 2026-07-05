import 'package:fixora/features/customer/controller/CustServiceController.dart';
import 'package:fixora/features/customer/model/custservicemodel.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
class Custprovlistcard extends StatelessWidget {
  final Custservicecontroller custservicecontroller = Get.find<Custservicecontroller>();
  final String name ;
  final String photolink;
  final String ratings;
  final String totalReviews;
  final String description;
  final String location;
  final String work;
   Custprovlistcard({super.key ,required this.name , required this.location , required this.photolink , required this.description , required this.work , required this.ratings , required this.totalReviews});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    CustServiceModel serviceModel;
    return Obx((){
      RxList currentList = custservicecontroller.currentList.value as RxList;
      if(custservicecontroller.searchBy.value == 2){
        currentList = custservicecontroller.categorysearchList.value as RxList;
      }
      else if(custservicecontroller.searchBy.value ==3 ){
      currentList = custservicecontroller.searchresultList.value as RxList;
      }
      else{
        currentList = custservicecontroller.servicesList.value as RxList;
      }
      if (custservicecontroller.isServicesLoaded.value) {
        return CircularProgressIndicator(
            color: AppPallete.black, backgroundColor: Colors.white);
      }
      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: currentList.length,
         itemBuilder: (context  , index) {
          if(custservicecontroller.searchBy.value == 2){
serviceModel = currentList[index];
          }
          else if(custservicecontroller.searchBy.value == 3){
            serviceModel = currentList[index];
          }
          else{
            serviceModel = currentList[index];
          }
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
                       serviceModel.provider?['photolink'] ?? "https://tse1.mm.bing.net/th/id/OIP.O-YsRFeIGoGOFl7t4cXTHQHaJ0?rs=1&pid=ImgDetMain&o=7&rm=3"), //ignore this we will add this later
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
                             Text(serviceModel.provider?['name']  ?? "name", style: GoogleFonts.sora(
                                 fontWeight: FontWeight.bold,
                                 fontSize: width * 0.04,
                                 color: AppPallete.black),),

                             SizedBox(height: width * 0.02,),
                             Text("50000 , ", style: TextStyle(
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
                     Text(work,
                       style: GoogleFonts.sora(fontWeight: FontWeight.bold,
                           fontSize: width * 0.08,
                           color: AppPallete.black),),
                     SizedBox(height: width * 0.01,),
                     Text(description, style: TextStyle(fontSize: width * 0.03,
                         fontWeight: FontWeight.w600,
                         color: AppPallete.textHint),),
                     SizedBox(height: width * 0.01,),
                     Text(location, style: TextStyle(color: AppPallete.black,
                         fontWeight: FontWeight.w600,
                         fontSize: width * 0.03),),
                     SizedBox(height: width * 0.02,),
                     Betterbutton(fs: width * 0.03,

                         extPad: width * 0.02,
                         onPressed: () {},
                         h: width * 0.1,
                         pad: width * 0.03,
                         ele: width * 0.03,
                         br: width * 0.03,
                         name: "Book Now",
                         backgroundColor: AppPallete.black
                         ,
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
