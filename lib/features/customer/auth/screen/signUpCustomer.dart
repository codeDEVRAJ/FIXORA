import 'package:fixora/features/customer/auth/controller/AuthController.dart';
import 'package:fixora/features/customer/auth/screen/widget/buttonCust.dart';
import 'package:fixora/features/customer/auth/screen/widget/richtextcust.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:form_validator/form_validator.dart';
import 'package:fixora/features/customer/auth/screen/widget/inputfieldCust.dart';
class Signupcustomer extends StatelessWidget {
  final GlobalKey<FormState> _form = GlobalKey<FormState>();

  final AuthController authController = Get.find<AuthController>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController cpasswordController = TextEditingController();
  final TextEditingController photolinkController = TextEditingController();
  final TextEditingController addresscontroller = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();
  final TextEditingController cityController = TextEditingController();

  Signupcustomer({super.key});



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _form,
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              double width = MediaQuery
                  .of(context)
                  .size
                  .width;
          
             return Center(
                child: Column(
                  children: [
                    Container(
                      height: width * 0.5,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(width * 0.03),
                              bottomRight: Radius.circular(width * 0.03)),
                          gradient: AppPallete.primaryGradient
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                child: Icon(Icons.cleaning_services, size: width * 0.05,),
                                backgroundColor: AppPallete.black,
                                radius: width * 0.06,
                              ),
                              SizedBox(width: width * 0.02,),
                              Text("Fixora", style: GoogleFonts.sora(
                                  color: AppPallete.onPrimary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: width * 0.07),),
          
                            ],
                          ),
          
                          SizedBox(height: width * 0.02,),
                          Column(
                            children: [
                              Text("Create Your Account", style: GoogleFonts.sora(
                                  color: AppPallete.black,
                                  fontSize: width * 0.08,
                                  fontWeight: FontWeight.bold),),
                              SizedBox(height: width * 0.02,),
                              Text(
                                "Join our community of professional and users today",
                                style: TextStyle(color: AppPallete.gray,
                                    fontSize: width * 0.03,
                                    fontWeight: FontWeight.normal),)
                            ],
                          )
                        ],
                      ),
          
                    ),
          
                    SizedBox(height: width * 0.06,),
                   Text("Customer Sign Up" , style: GoogleFonts.poppins(
                     fontSize: width*0.06 ,
                     fontWeight: FontWeight.bold ,
                     shadows: [BoxShadow(
                       color: AppPallete.black.withOpacity(0.02) ,
                       spreadRadius: width*0.01
                     )],

                   ),),
                    
                    SizedBox(height: width*0.06,) ,
                    Container(

                      decoration: BoxDecoration(
                        gradient: AppPallete.primaryGradient ,
                        borderRadius: BorderRadius.circular(width*0.03)
                      ),
                      child: Padding(
                        padding:  EdgeInsets.all(width *0.03),
                        child: Column(
                          children: [
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(2).maxLength(10).build(), hintText: "Enter Your Name",
                                iconData: Icons.person_outline,
                                nameInputField: "Name", controller: nameController) ,

                            Inputfieldcust(validatorCallBack: ValidationBuilder().email().build(), hintText: "Enter Your Email",
                                iconData: Icons.email,
                                nameInputField: "Email", controller: emailController),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().required().regExp(RegExp(r'^[0-9]{10}$'), "Enter Valid Phone Number").build(), hintText: "Enter Your Phone Number",
                                iconData: Icons.phone,
                                nameInputField: "Phone Number", controller: phoneNumberController) ,

                            Inputfieldcust(validatorCallBack: ValidationBuilder().url().required("Enter a valid Photo Link").build(), hintText: "Enter Your Photo Link",
                                nameInputField: "Photo Url", controller: photolinkController , iconData: CupertinoIcons.camera,),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(15).maxLength(80).build(),
                                hintText: "Enter Your Address",
                                nameInputField: "Address",
                                controller: addresscontroller  , iconData: CupertinoIcons.location,),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(3).maxLength(12).build(),
                                hintText: "Enter Your City Name", nameInputField: "City",
                                controller: cityController ,
                              iconData:Icons.location_city ,
                            ),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().required().regExp(RegExp(r'^[0-9]{6}$'), "Enter A Valid Pin Code").build(),
                                hintText: "Pin Code",
                                nameInputField: "Pin Code",
                                controller: pincodeController ,
                              iconData: CupertinoIcons.map_pin_ellipse,
                            ),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(6).maxLength(8).build(), hintText: "Enter Your Password",
                                iconData: Icons.lock_open_sharp,
                                nameInputField: "Password", controller: passwordController ,
                            isObsecure: true,
                            ) ,
                            Inputfieldcust(validatorCallBack: (value){
                              if(passwordController.text != value){
                                return "Enter Correct Confirm Password";
                              }else{
                                return null;
                              }
                            },
                              iconData: Icons.security,
                                hintText: "Enter Confirm Password",
                                nameInputField: "Confirm Password", controller: cpasswordController ,
                              isObsecure: true,
                            )
                          ],
                        ),
                      ),
                    ) , 
                    SizedBox(height: width*0.03,) , 
                    Padding(
                      padding:  EdgeInsets.all(width *0.07),
                      child: Richtextcust(firstLine: "By tapping 'Create Account', You Agree to our " , nav : "Terms of Service and Privacy Policy" , onPressed: (){},),
                    ),
                    SizedBox(height: width*0.03,) ,
                    Padding(
                      padding:  EdgeInsets.fromLTRB(width*0.1, 0, width*0.1, 0),
                      child: Obx(() =>
                         ButtonCust(onPressed: ()async{
                           try{
                          if(_form.currentState!.validate() && authController.isSignUpLoading.value == false){
                            await authController.signup(nameController.text.trim(),
                                emailController.text.trim(), passwordController.text.trim(),
                                pincodeController.text.trim(),
                                addresscontroller.text.trim(), phoneNumberController.text.trim(),
                                "customer", photolinkController.text.trim(),
                                cityController.text.trim());
                            Get.offAllNamed(RouteName.verifyemailcustPage , arguments:[ emailController.text.trim(), passwordController.text.trim()],);
                          }}catch(e){
                             print(e);
                             Get.snackbar("Invalid Information", "Please enter a valid information for sign up",duration: Duration(seconds :(3)), snackStyle: SnackStyle.FLOATING , snackPosition: SnackPosition.TOP , );
                             authController.isSignUpLoading.value = false;
                           }
                        },
                            name: authController.isSignUpLoading.value ?  "....Loading" :"Create Account",
                            buttonColor: AppPallete.white,
                            backgroundColor: AppPallete.darkBlue),
                      ),
                    ) ,
                    SizedBox(height: width*0.04,) ,
                    Text("Already have an account ?" , style: TextStyle(color: AppPallete.textHint , fontWeight: FontWeight.w500 , fontSize: width*0.03 ),) ,
                    SizedBox(height: width*0.02,) ,
                    InkWell(
                        onTap: (){
                         Get.offAllNamed(RouteName.logincustPage);
                        },
                        child: Text("Login to Fixora" , style: TextStyle(color: AppPallete.primary , fontSize: width*0.03 , fontWeight: FontWeight.w500),)),
                    SizedBox(height:width*0.2)
                    
                    
                  ],
                ),
              );
            },
          ),
        ),
      )
    );
  }
}


