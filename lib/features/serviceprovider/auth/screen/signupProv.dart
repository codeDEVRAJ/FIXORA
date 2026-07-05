import 'package:fixora/features/serviceprovider/auth/controller/authControllerPro.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:get/get.dart';
import 'package:fixora/features/customer/auth/screen/widget/buttonCust.dart';
import 'package:fixora/features/customer/auth/screen/widget/inputfieldCust.dart';
import 'package:fixora/features/customer/auth/screen/widget/richtextcust.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';
import 'package:google_fonts/google_fonts.dart';
class Signupprov extends StatelessWidget {
  const Signupprov({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthControllerPro authControllerPro=Get.put(AuthControllerPro());
    final GlobalKey<FormState> _form = GlobalKey<FormState>();
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController cpasswordController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController photolinkController = TextEditingController();
    final TextEditingController serviceCategoryController = TextEditingController();
    final TextEditingController adhaarcardController = TextEditingController();
    final TextEditingController pancardController = TextEditingController();
    final TextEditingController addressController = TextEditingController();
    final TextEditingController professionController = TextEditingController();
    final TextEditingController certificationController = TextEditingController();
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _form,
          child: LayoutBuilder(
            builder: (BuildContext context , BoxConstraints constraint) {
              double width = MediaQuery
                  .of(context)
                  .size
                  .width;
              return Center(
                child: Column(
                  children: [
                    Container(
                      width: width,
                      decoration: BoxDecoration(
                        gradient: AppPallete.accentGradient,
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(width * 0.03),
                            bottomRight: Radius.circular(width * 0.03)),
                      ),
                      child: Column(

                        children: [
                          Padding(
                            padding:  EdgeInsets.only(top: width*0.065),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [

                                CircleAvatar(
                                  backgroundColor: AppPallete.black,
                                  radius: width * 0.07,
                                  child: Icon(Icons.cleaning_services_sharp,
                                    size: width * 0.05, color: AppPallete.white,),
                                ),
                                SizedBox(width: width * 0.03,),
                                Text("Fixora", style: GoogleFonts.sora(
                                    color: AppPallete.onPrimary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: width * 0.07))

                              ],
                            ),
                          ),

                          SizedBox(height: width*0.03,) ,

                          Column(
                            children: [
                              Text("Create Your Provider Account..." ,textAlign: TextAlign.center, maxLines :2,softWrap:true ,style: GoogleFonts.sora(color: AppPallete.black , fontSize: width*0.07 ,fontWeight: FontWeight.w900),),

                          SizedBox(height: width*0.04,) ,
                          Text("Join Our Community Of Professional And User Only",style: TextStyle(color: AppPallete.white , fontWeight: FontWeight.w600 , fontSize: width*0.03),),
                          SizedBox(height: width*0.04,)
                            ],
                          ) ,

                        ],
                      ),
                    ),

                    SizedBox(height: width * 0.06,),
                    Text("Provider Sign Up",style: GoogleFonts.sora(
                      fontSize: width*0.06 ,
                      fontWeight: FontWeight.bold,
                      color: AppPallete.black
                    ),) ,
                    SizedBox(height: width*0.04,) ,
                    Container(
                      width: width,
                      decoration: BoxDecoration(
                        gradient: AppPallete.accentGradient ,
                        borderRadius: BorderRadius.circular(width*0.03)
                      ),
                      alignment: Alignment.center,
                      child: Padding(
                        padding:  EdgeInsets.all(width*0.03),
                        child: Column(
                          children: [
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(2).maxLength(10).build(),
                                hintText: "Enter Name",
                                nameInputField: "Name", controller: nameController),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().email().build(),
                                hintText: "Enter Email",
                                nameInputField: "Email",
                                controller: emailController),

                            Inputfieldcust(validatorCallBack: ValidationBuilder().phone().build(),
                                hintText: "Enter Phone Number",
                                nameInputField: "PhoneNumber",
                                controller: phoneController),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().url().build(),
                                hintText: "Enter Photo Link",
                                nameInputField: "Photo Link",
                                controller: photolinkController),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(4).maxLength(20).build(),
                                hintText: "Service Category",
                                nameInputField: "Service Category",
                                controller: serviceCategoryController),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(12).maxLength(12).build(),
                                hintText: "Adhaar Card",
                                nameInputField: "Adhaar Card",
                                controller: adhaarcardController),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(10).maxLength(10).build(),
                                hintText: "Pan Card",
                                nameInputField: "Pan Card",
                                controller: pancardController),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(15).maxLength(50).build(),
                                hintText: "Address",
                                nameInputField: "Address",
                                controller: addressController),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(6).maxLength(8).build(), hintText: "Enter Password",
                                nameInputField: "Password",
                                controller: passwordController),
                            Inputfieldcust(validatorCallBack: (value){
                              if( passwordController.text != value){
                                return "Enter Correct Confirm Password";
                              }else{
                                return null;
                              }
                            }, hintText: "Enter Confirm Password",
                                nameInputField: "Confirm Password",
                                controller: cpasswordController),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: width*0.03,),
                    Padding(
                      padding:  EdgeInsets.all(width*0.04),
                      child: Obx(()=>
                         ButtonCust(onPressed: ()async{
                           try {
                             if (_form.currentState!.validate() &&
                                 authControllerPro.isSignUpLoading.value ==
                                     false) {
                               await authControllerPro.SignUpPro(
                                   emailController.text.trim(),
                                   passwordController.text.trim(),
                                   nameController.text.trim(),
                                   phoneController.text.trim(),
                                   photolinkController.text.trim(),
                                   "provider",
                                   serviceCategoryController.text.trim(),
                                   adhaarcardController.text.trim(),
                                   pancardController.text.trim(),
                                   addressController.text.trim(),
                                 professionController.text.trim(),
                                 certificationController.text.trim()
                               );
                               Get.offAllNamed(RouteName.verifyemailproPage, arguments: [emailController.text.trim() , passwordController.text.trim()]);
                               Get.snackbar("Check email",
                                   "We have sent an confirmation link please click ",
                                   snackPosition: SnackPosition.BOTTOM,
                                   colorText: AppPallete.white,
                                   backgroundColor: AppPallete.black,
                                   duration: Duration(seconds: (3)));
                             }
                           }catch(e){
                             print(e);
                             Get.snackbar("Invalid Information", "Please enter a valid information for sign up",duration: Duration(seconds :(3)), snackStyle: SnackStyle.FLOATING , snackPosition: SnackPosition.TOP , );
                             authControllerPro.isSignUpLoading.value = false;

                           }
                          return;
                        },
                            name: authControllerPro.isSignUpLoading.value?"...Loading": "Sign Up",
                            buttonColor: AppPallete.offWhite,
                            backgroundColor: AppPallete.black),
                      ),
                    ),
                    SizedBox(height: width*0.03,) ,
                    Richtextcust(firstLine: "Already have an account ? ",
                        nav: "Login" , onPressed: (){
                      Get.toNamed(RouteName.loginproPage);
                      },),
                    SizedBox(height: width*0.04,)


                  ],
                ),
              );
            }
          ),
        ),
      )

    );
  }
}
