
import 'package:fixora/features/customer/auth/screen/widget/inputfieldCust.dart';
import 'package:fixora/features/customer/auth/screen/widget/richtextcust.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/inputfield.dart';
import 'package:fixora/features/serviceprovider/controller/proaddservicecontroller.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:form_validator/form_validator.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fixora/features/serviceprovider/screen/widget/Addserviceprowidget/dropdownmenupro.dart';
class Addservicepro extends StatelessWidget {
  final proAddserviceController proaddservicecontroller  = Get.find<proAddserviceController>();

   Addservicepro({super.key});
  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController shortdescController =TextEditingController();
  final TextEditingController chargesController = TextEditingController();
  final TextEditingController durationController  = TextEditingController();
  final TextEditingController operationalareaController = TextEditingController();
  final TextEditingController servicetagsController = TextEditingController();
  final TextEditingController contactphoneController = TextEditingController();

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
      body:Form (
        key: _form,
        child: SingleChildScrollView(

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
                              Inputfieldcust(validatorCallBack: ValidationBuilder().required().build() ,iconData: Icons.home_repair_service, hintText: "e.g. Professional Deep Cleaning Service,", nameInputField: "Service Title", controller: titleController),
                              Text("Max 60 characters",textAlign : TextAlign.end,style: GoogleFonts.romanesco(fontWeight: FontWeight.w600 ,fontSize: width*0.03 , color: AppPallete.textHint),), SizedBox(height: width*0.03,) ,
          
                            ],
                          ),
                        ),
          
                        SizedBox(height: width*0.02,),
                        Padding(
                          padding:  EdgeInsets.all(width*0.03),
                          child: Dropdownmenupro(label: "Category",
                              items: const['cleaning','automobile','painting' ,'carpainter' ,'event manager','plumbing','electronics'],
                              onChanged: (newValue) {

                                if (newValue == null || newValue.isEmpty) {
                                  Get.snackbar(
                                    "Category",
                                    "Please select the category",
                                  );
                                  return;
                                }
                                proaddservicecontroller.selectedCategory = newValue;

                              },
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
                                    validatorCallBack: ValidationBuilder().required().regExp(RegExp(r'^[0-9]'), 'Enter a valid price').build(),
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
                                    validatorCallBack: ValidationBuilder().required().regExp(RegExp(r'^[0-9]'), 'Enter a valid number of hours').build(),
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
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Column(
                                children: [
                                  Text("Start Time",softWrap:true,style: TextStyle(color: AppPallete.black ,fontWeight: FontWeight.w500,fontSize: maxWidth*0.03 ),),
                                  SizedBox(height: maxWidth*0.02,),
                                 Obx(()=> GestureDetector(
                                   onTap: ()async{
                                     final TimeOfDay? StartTime  = await showTimePicker(context: context,
                                         initialTime: TimeOfDay.now() , builder: (context , child){
                                       return Theme(data: Theme.of(context).copyWith(
                                         colorScheme: ColorScheme.light(
                                           onSurface: AppPallete.black ,
                                           surface: AppPallete.white ,
                                           primary: AppPallete.royalBlue ,
                                           onPrimary: AppPallete.white
                                         )
                                       ), child: child!);
                                         });
                                     if(StartTime != null){
                                       proaddservicecontroller.selectedStartTime.value =StartTime.format(context);
                                     }
                                   },
                                   child: Container(
                                     width: maxWidth*0.4,
                                     padding: EdgeInsets.all(maxWidth*0.03),
                                     decoration: BoxDecoration(
                                       color: AppPallete.white,
                                       border: Border.all(
                                         color: AppPallete.textHint
                                       ),
                                       borderRadius: BorderRadiusGeometry.circular(maxWidth*0.03)
                                     ),
                                     child: Text(proaddservicecontroller.selectedStartTime.value , textAlign: TextAlign.center ,softWrap: true,),
                                   ),
                                 ))
          
                                ],
                              ) ,
                              SizedBox(width: maxWidth*0.02,),
                              Column(
                                children: [
                                  Text("End Time" ,softWrap: true  ,style: TextStyle(color: AppPallete.black , fontSize: maxWidth*0.03 , fontWeight: FontWeight.bold),) ,
                                  SizedBox(height: maxWidth*0.02 ,),
                                  Obx(()=> GestureDetector(
                                    onTap: ()async{
                                      final TimeOfDay? EndTime = await showTimePicker(context: context,
                                          initialTime: TimeOfDay.now() , builder: (context , child){
                                        return Theme(data: Theme.of(context).copyWith(colorScheme: ColorScheme.light(
                                          primary: AppPallete.royalBlue ,
                                          onPrimary: AppPallete.white ,
                                          surface: AppPallete.white ,
                                          onSurface: AppPallete.black
                                        )), child: child!) ;
                                          });
                                      if(EndTime != null){
                                        proaddservicecontroller.selectedEndTime.value = EndTime.format(context);
                                      }
                                    },
                                    child: Container(
                                      width: maxWidth*0.4,
                                      padding: EdgeInsets.all(maxWidth*0.03),
                                      decoration: BoxDecoration(
                                        color: AppPallete.white ,
                                        borderRadius: BorderRadiusGeometry.circular(maxWidth*0.03),
                                        border: Border.all(
                                          color: AppPallete.textHint
                                        )
                                      ),
                                      child: Text(proaddservicecontroller.selectedEndTime.value , softWrap: true ,textAlign: TextAlign.center,),
                                    ),
                                  ))
          
                                ],
                              )
                            ],
                          ) ,
                        ],
                      ),
                    ),
                  );
                }) ,
                SizedBox(height: width*0.02,) ,
                LayoutBuilder(builder: (BuildContext context , BoxConstraints constraint){
                  double maxWidth = constraint.maxWidth;
                  return SizedBox(
                    width: maxWidth,
                    child: Card(
                      elevation: maxWidth*0.03,
                      color: AppPallete.white,
                      shadowColor: AppPallete.textHint.withOpacity(0.4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(maxWidth*0.03),
                      ),
                      child: Padding(
                        padding:  EdgeInsets.all(maxWidth*0.03),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Final Touches" ,softWrap: true,style: GoogleFonts.sora(color: AppPallete.black , fontWeight: FontWeight.w600 , fontSize: maxWidth*0.05 ), overflow: TextOverflow.ellipsis) ,
                            SizedBox(height: maxWidth*0.02,)  ,
                            Text("Tags  , notes and policy" ,style: TextStyle(color: AppPallete.textHint ,fontWeight: FontWeight.w500 ,fontSize: maxWidth*0.03),) ,
                            SizedBox(height: maxWidth*0.02,) ,
                            Text("Service Tags" ,style: TextStyle(color: AppPallete.black , fontSize: maxWidth*0.03 , fontWeight: FontWeight.w600),) ,
                            SizedBox(height: maxWidth*0.01,) ,
                            Padding(
                              padding:  EdgeInsets.all(maxWidth*0.01),
                              child: Inputfield(wi: maxWidth,
                                  controller: servicetagsController,
                                  validatorCallBack:  ValidationBuilder().required().build(),
                                  iconData: Icons.tag,
                                  hintText: "Deep Cleaning , Sanitization , Eco-friendly"  , ),
                            ) ,
                            SizedBox(height: maxWidth*0.01,) ,
                            Text("Cancellation Policy" ,style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.bold  , fontSize: maxWidth*0.03),) ,
                            Padding(
                              padding:  EdgeInsets.all(maxWidth*0.02),
                              child: Container(
                                width: maxWidth,
                                decoration: BoxDecoration(
                                  color: AppPallete.offWhite.withOpacity(0.8) ,
                                  borderRadius: BorderRadiusGeometry.circular(maxWidth*0.03) ,
                                  border: Border.all(
                                    width: maxWidth*0.001
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppPallete.black.withOpacity(0.2) ,
                                      blurRadius: maxWidth*0.001
                                    )
                                  ]
                                ),
                                child: Padding(
                                  padding:  EdgeInsets.all(maxWidth*0.03),
                                  child: Text("Standard(24h Full Refund)" ,style: TextStyle(color: AppPallete.textHint ,fontSize: maxWidth*0.04 ,fontWeight: FontWeight.bold),),
                                ),
                              ),
                            ) ,
                            SizedBox(height: maxWidth*0.03,) ,
                            Text("Contact Phone" ,style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.bold ,fontSize: maxWidth*0.03),) ,
                            SizedBox(height: maxWidth*0.02,) ,
                            Padding(
                              padding:EdgeInsets.all(maxWidth*0.03),
                              child: Inputfield(wi: maxWidth,
                                  controller: contactphoneController,
                                  validatorCallBack: ValidationBuilder().required().regExp(RegExp(r'^[0-9]{10}$'), 'Enter a valid phone number').build(),
                                  iconData: Icons.phone_iphone_outlined,
                                  hintText: "9823122345"),
                            ),
          
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Obx(()=>
                                  Checkbox(value: proaddservicecontroller.isChecked.value,
                                      onChanged: (value){
                                    proaddservicecontroller.isChecked.value = value!;

                                    if(value == false){
                                      proaddservicecontroller.isChecked.value = false;
                                    }
                                    else{
                                      proaddservicecontroller.isChecked.value = true;
                                    }
                                  }
                                  ),
                                ),
                                Expanded(
                                  child: Richtextcust(firstLine: "I agree to the ", nav: " Service Provider Terms ",
                                      onPressed: (){} ,lastLine : " and verify that all information provided is accurate"),
                                ),],
                            )
          
                          ],
                        ),
                      ),
                    ),
                  );
                })
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
          child: Container(
            padding: EdgeInsets.all(width*0.03),
        decoration: BoxDecoration(color: AppPallete.white.withOpacity(0.9),
        borderRadius: BorderRadius.only(
          topLeft:Radius.circular(width*0.03 ),
          topRight:Radius.circular(width*0.03 )
        )
        ),
            child: Row(
              children: [
                Expanded(
                    flex: 1,
                    child: Betterbutton(
                        extPad: width*0.01,
                        fs: width*0.04,
                        onPressed: (){
                          Get.back();
                        },
                        h: width*0.2,
                        w: width*0.2,
                        pad: width*0.03,
                        ele: width*0.02,
                        br: width*0.03,
                        name: "Cancel",
                        backgroundColor: AppPallete.white,
                        foregroundColor: AppPallete.coralRed)) ,
                Expanded(
                  flex: 1,
                  child:  Betterbutton(
                    extPad: width*0.01,
                    fs: width*0.04,
                    onPressed: ()async{

                      try {
                        if(!_form.currentState!.validate()) {
                          return;
                        }
                        if(!proaddservicecontroller.isChecked.value){
                          Get.snackbar("Terms Required", "Please accept terms before publishing" , backgroundColor: AppPallete.white );
                          return;
                        }
                        if (proaddservicecontroller.selectedCategory.isEmpty) {
                          Get.snackbar(
                            "Category Required",
                            "Please select a category",
                          );
                          return;
                        }

                        await proaddservicecontroller.Addservice(
                            titleController.text.trim(),
                            proaddservicecontroller.selectedCategory,
                            shortdescController.text.trim(),
                            chargesController.text.trim(),
                            durationController.text.trim(),
                            operationalareaController.text.trim(),
                            proaddservicecontroller.is7daysavailable.value,
                            proaddservicecontroller.selectedStartTime.value,
                            proaddservicecontroller.selectedEndTime.value,
                            servicetagsController.text,
                            contactphoneController.text.trim());
                        if (proaddservicecontroller.isServiceAdded.value) {

                          Get.snackbar(
                            "Success",
                            "Service Published",
                          );

                          Get.offAllNamed(RouteName.getprobottomnavPage());

                        } else {

                          Get.snackbar(
                            "Failed",
                            "Service not added",
                          );

                        }
                      }catch(e){
                         Get.snackbar("Something went wrong", e.toString() , duration: Duration(seconds: 5));
                         print(e);
                      }
                    },
                    h: width*0.2,
                    pad: width*0.03,
                    ele: width*0.02,
                    br: width*0.03,
                    name: "Publish Service",
                    backgroundColor: AppPallete.cyanAccent,
                    foregroundColor: AppPallete.white),)
              ],
            ),
      ) ,),
    );
  }
}
