import 'dart:math';

import 'package:fixora/features/customer/auth/screen/widget/inputfieldCust.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/categoriesBox.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/inputfield.dart';
import 'package:fixora/features/serviceprovider/controller/proaddservicecontroller.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fixora/features/serviceprovider/screen/widget/Addserviceprowidget/dropdownmenupro.dart';
class Addservicepro extends StatelessWidget {
  final proAddserviceController proaddservicecontroller = Get.put(proAddserviceController());
   Addservicepro({super.key});
  
  final TextEditingController serviceController = TextEditingController();
  final TextEditingController shortdescController =TextEditingController();
  final TextEditingController chargesController = TextEditingController();
  final TextEditingController durationController  = TextEditingController();
  final TextEditingController operationalareaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: AppPallete.black,
        ),
        elevation: width*0.03,
        backgroundColor: AppPallete.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Create Service",style: GoogleFonts.sora(color:AppPallete.black, fontSize: width*0.04 , fontWeight: FontWeight.bold),) , 
            SizedBox(height: width*0.02,) ,
            Text("Fill in the details to list your experience",style: TextStyle(color:AppPallete.textHint ,fontWeight: FontWeight.w600 ,fontSize: width*0.03 ),) ,
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.fromLTRB(width*0.04 , width*0.08 , width*0.04, width*0.04),
          child: Column(
            children: [
              SizedBox(width: width,
              child: Card(
                elevation: width*0.03,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(width*0.04) ,
                ),
                color: AppPallete.white,
                shadowColor: AppPallete.textHint.withOpacity(0.3),
                child: Padding(
                  padding:  EdgeInsets.all(width*0.05),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Service Identity" ,style: GoogleFonts.sora(color: AppPallete.black, fontSize: width*0.05 , fontWeight: FontWeight.bold),) ,
                      SizedBox(height: width*0.02,) ,
                      Text("Basic details about what you offer",style: TextStyle(color: AppPallete.black.withOpacity(0.6) ,fontWeight: FontWeight.w500, fontSize: width*0.03),) ,
                      SizedBox(height: width*0.03,) ,
                      Padding(
                        padding:  EdgeInsets.all(width*0.02),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Inputfieldcust(validatorCallBack: (value){
                              if(value == null ||value.isEmpty){
                                return 'this field is important';
                              }
                              return null;
                            },iconData: Icons.home_repair_service, hintText: "e.g. Professional Deep Cleaning Service,", nameInputField: "Service Title", controller: serviceController),
                            Text("Max 60 characters",textAlign : TextAlign.end,style: GoogleFonts.romanesco(fontWeight: FontWeight.w600 ,fontSize: width*0.03 , color: AppPallete.textHint),), SizedBox(height: width*0.03,) ,

                          ],
                        ),
                      ),

                      SizedBox(height: width*0.02,),
                      Padding(
                        padding:  EdgeInsets.all(width*0.03),
                        child: Dropdownmenupro(label: "Category",
                            items: const['cleaning','automobile','painting' ,'carpainter' ,'event manager','plumbing','electronics'],
                            onChanged: (newValue){
                          proaddservicecontroller.selectedCategory = newValue!;
                            }
                        ),
                      ),
                      SizedBox(height: width*0.02,),

                      Text("Short Description",style: TextStyle(color: AppPallete.black ,fontWeight: FontWeight.bold , fontSize: width*0.03 ),) ,
                      SizedBox(height: width*0.01,) ,
                      Padding(
                        padding:  EdgeInsets.all(width*0.03),
                        child: TextField(
                          maxLines: 6,
                          minLines: 4,
                          controller: shortdescController,
                          style: TextStyle(color: AppPallete.black ,fontSize: width*0.03 ,fontWeight: FontWeight.w500),
                          decoration: InputDecoration(
                            hintText: "Describe your service in details , including unique selling points" ,
                            hintStyle: TextStyle(color: AppPallete.textHint , fontWeight: FontWeight.w600  , fontSize: width*0.03) ,
                            contentPadding: EdgeInsets.all(width*0.02),
                            enabledBorder: OutlineInputBorder(
                              borderRadius:BorderRadius.circular(width*0.02) ,
                              borderSide:BorderSide(
                                color: AppPallete.black,
                                width: width*0.004
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppPallete.black ,
                                width: width*0.005
                              )
                            )
                          ),
                        ),
                      ),


                   ],
                  ),
                ),
              ),
              ) ,
              SizedBox(height: width*0.03,) ,
              LayoutBuilder(builder: (BuildContext context , BoxConstraints constraints){
                double maxWidth  = constraints.maxWidth;
                return Card(
                  elevation: maxWidth*0.02, 
                  color: AppPallete.white,
                  shadowColor: AppPallete.hintGray.withOpacity(0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(maxWidth*0.04) ,
                  ),
                  child: Padding(
                    padding:  EdgeInsets.all(maxWidth*0.05),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Pricing & Estimates" ,style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: maxWidth*0.06),) , 
                        SizedBox(height: maxWidth*0.02,) , 
                        Text("Set your rates and work duration" ,style: TextStyle(color: AppPallete.textHint ,fontSize: maxWidth*0.03 , fontWeight: FontWeight.w500),) ,
                        SizedBox(height: maxWidth*0.04,) ,

                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Charges per hour",
                                overflow: TextOverflow.ellipsis,
                                softWrap: true,
                                style: TextStyle(color: AppPallete.textHint,fontWeight: FontWeight.w600 ,fontSize: maxWidth*0.04),),
                              SizedBox(height: maxWidth*0.02,) ,

                              Inputfield(controller: chargesController,
                                  wi: maxWidth*0.4,
                                  iconData: Icons.currency_rupee,
                                  hintText: "0.00"),
                            ],
                          ),
                          SizedBox(width: maxWidth*0.03,) ,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                 Text("Estimated Duration",
                                  maxLines: 2,
                                  style: TextStyle(color: AppPallete.textHint,fontWeight: FontWeight.w600 ,fontSize: maxWidth*0.04),),
                              SizedBox(height: maxWidth*0.02,) ,

                              Inputfield(wi: maxWidth*0.4,
                                 controller: durationController,
                                 iconData: Icons.watch_later_outlined,
                                 hintText: "Hours")
                            ],
                          ),
                        ],),
                        SizedBox(height: maxWidth*0.03,),
                        Text("Pricing Options",style: TextStyle(color: AppPallete.black,),),
                       Padding(
                         padding:  EdgeInsets.all(maxWidth*0.02),
                         child: InkWell(
                           onTap: (){},
                           child: Container(
                             decoration: BoxDecoration(
                               color: AppPallete.skyBlue,
                               borderRadius: BorderRadiusGeometry.circular(maxWidth*0.03) ,
                             ),
                             child: Padding(
                               padding:  EdgeInsets.all(maxWidth*0.03),
                               child: Text("Hourly Rate",softWrap: true,style: TextStyle(color: AppPallete.white , fontSize: maxWidth*0.03 , fontWeight: FontWeight.w600),),
                             ),
                           ),
                         ),
                       )
                        
                      ],
                    ),
                  ),
                );

              }) , 
              SizedBox(height: width*0.03,) ,
              LayoutBuilder(builder: (BuildContext context , BoxConstraints constraint){
                double maxWidth =constraint.maxWidth;
                return Card(
                  elevation: maxWidth*0.03,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(maxWidth*0.03),),
                  shadowColor: AppPallete.textHint.withOpacity(0.3),
                  child: Padding(
                    padding:  EdgeInsets.all(maxWidth*0.04),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Logistic and availability",style: TextStyle(color: AppPallete.black,fontWeight: FontWeight.bold,fontSize: maxWidth*0.05,)),
                      Text("Where and when do you work?",style: TextStyle(color: AppPallete.textHint, fontSize: maxWidth*0.03,fontWeight: FontWeight.w500),),
                        SizedBox(height: maxWidth*0.03,),
                        Text("Operational Area",style: TextStyle(color: AppPallete.black,fontSize: maxWidth*0.03 , fontWeight: FontWeight.w600),) ,
                        SizedBox(height: width*0.03,) ,
                        Inputfield(wi: width,
                            controller: operationalareaController,
                            iconData: Icons.map_outlined,
                            hintText: "E.g. Mumbai ,Navi mumbai ,Pune") ,
                        SizedBox(height: maxWidth*0.03,),
                        Text("Available days",style: TextStyle(color: AppPallete.black,fontSize: maxWidth*0.03 , fontWeight: FontWeight.w600),) ,
                        SizedBox(height: maxWidth*0.03,) ,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Obx(() => Betterbutton(
                              fs: maxWidth*0.04,
                              extPad:maxWidth*0.02,
                              onPressed: () {
                                proaddservicecontroller
                                    .is7daysavailable
                                    .value =1;
                              },
                              h: maxWidth*0.2,
                              pad: maxWidth*0.03,
                              ele: maxWidth*0.03,
                              br: maxWidth*0.03,
                              w:width*0.35,
                              name: "Available 7 Days",
                              iconData: Icons.event_available,
                              iconColor: proaddservicecontroller.is7daysavailable.value == 1? AppPallete.royalBlue : AppPallete.textHint,
                              backgroundColor:
                              proaddservicecontroller
                                  .is7daysavailable
                                  .value== 1
                                  ? AppPallete.lightBlue
                                  : AppPallete.white,

                              foregroundColor:
                              proaddservicecontroller
                                  .is7daysavailable
                                  .value == 1
                                  ? AppPallete.royalBlue
                                  : AppPallete.textHint,
                            )),

                        Obx(() => Betterbutton(
                          fs: maxWidth*0.04,
                          extPad:maxWidth*0.02,
                          onPressed: () {
                            proaddservicecontroller
                                .is7daysavailable
                                .value =2;
                          },

                          h: maxWidth*0.2,
                          pad: maxWidth*0.03,
                          ele: maxWidth*0.03,
                          br: maxWidth*0.03,
                          iconColor: proaddservicecontroller.is7daysavailable.value == 2? AppPallete.textHint : AppPallete.royalBlue,
                          iconData : CupertinoIcons.hourglass_tophalf_fill,
                          w: maxWidth*0.35,
                          name: "Available 6 Days",

                          backgroundColor:
                          proaddservicecontroller
                              .is7daysavailable
                              .value== 2
                              ? AppPallete.lightBlue
                              : AppPallete.white,

                          foregroundColor:
                          proaddservicecontroller
                              .is7daysavailable
                              .value== 2
                              ? AppPallete.royalBlue
                              : AppPallete.textHint,
                        ))
                          ],
                        ),
                        SizedBox(height: width*0.03,),
                        Row(
                          children: [
                            Column(
                              children: [
                                Text("Start Time",softWrap:true,style: TextStyle(color: AppPallete.textHint ,fontWeight: FontWeight.w500,fontSize: maxWidth*0.03 ),),
                                SizedBox(height: maxWidth*0.02,),
                                Container(
                                  child: TimePickerDialog(initialTime: TimeOfDay(hour: 12, minute: 00)),
                                )
                              ],
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}
