import 'package:fixora/features/customer/controller/CustServiceController.dart';
import 'package:fixora/features/customer/model/custservicemodel.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
class Recommendedforyouhome extends StatelessWidget {
  final String name ;
  final String rupees;
  final String description;
  final String hours;
  final String rating;
  final String photoUrl;
  final Custservicecontroller custservicecontroller = Get.find<Custservicecontroller>();
   Recommendedforyouhome({super.key,required this.hours,required this.photoUrl, required this.description , required this.rating, required this.name, required  this.rupees});

  @override
  Widget build(BuildContext context) {
    CustServiceModel serviceModel;
    double width= MediaQuery.of(context).size.width;
    return Obx(()=>
    ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: custservicecontroller.servicesList.length,
        itemBuilder: (context , index){
          serviceModel = custservicecontroller.servicesList[index];
          return SizedBox(
        width : width,
        child: Card(
          color: AppPallete.white,
          shadowColor: AppPallete.black.withOpacity(0.1),shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(width*0.03) ,
        ),
          elevation: width*0.03,
          child: Row(
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(width*0.04),
                child: Image(image: NetworkImage(serviceModel.Provider?['photolink'] ?? "https://tse1.mm.bing.net/th/id/OIP.O-YsRFeIGoGOFl7t4cXTHQHaJ0?rs=1&pid=ImgDetMain&o=7&rm=3"),
                  height: width*0.15 , width: width*0.15,fit: BoxFit.cover,),
              ) ,
              SizedBox(width: width*0.02,) ,
              Expanded(
                child: Padding(
                  padding:  EdgeInsets.all(width*0.02),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Text(serviceModel.title ?? "title",overflow: TextOverflow.ellipsis, maxLines: 1, style: GoogleFonts.sora(fontWeight: FontWeight.bold , fontSize: width*0.04, color: AppPallete.black),),
                          Spacer(),
                          Text("₹ ${serviceModel.price}" ?? "Price" ,overflow: TextOverflow.ellipsis, style: GoogleFonts.sora(color: AppPallete.black ,fontWeight: FontWeight.w700 ,fontSize: width*0.03),)
                        ],
                      ) ,
                      Row(
                        children: [
                          Expanded(
                              flex:4,
                              child: Text(serviceModel.desc?? "Description" ,overflow: TextOverflow.ellipsis , maxLines: 2, style: TextStyle(color: AppPallete.textHint , fontSize: width*0.03, fontWeight: FontWeight.w500),)),
                          Spacer(),
                          IconButton(
                              onPressed: (){

                          }, icon: Icon(CupertinoIcons.forward,size: width*0.04,color: AppPallete.black,))
                        ],
                      ) ,
                      Row(
                        children: [
                          Icon(Icons.timelapse_rounded , size: width*0.03 , color: AppPallete.textHint,),
                          Text(hours , style: TextStyle(color: AppPallete.textHint,fontSize: width*0.02,fontWeight: FontWeight.w600),),
                          SizedBox(width: width*0.02,),
                          Icon(Icons.star_purple500,size: width*0.02,color: AppPallete.textHint,),
                          Text(rating,style: TextStyle(color: AppPallete.textHint, fontWeight: FontWeight.w500, fontSize: width*0.02),)
                        ],
                      ),


                    ],
                  ),
                ),
              ),

            ],
          ),
        ),
      );
    }
    )
    );
  }
}
