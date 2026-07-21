import 'package:fixora/features/customer/auth/screen/widget/buttonCust.dart';
import 'package:fixora/features/customer/auth/screen/widget/inputfieldCust.dart';
import 'package:fixora/features/customer/auth/screen/widget/richtextcust.dart';
import 'package:fixora/features/serviceprovider/auth/controller/authControllerPro.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';
import 'package:google_fonts/google_fonts.dart';
class Loginprov extends StatelessWidget {
  const Loginprov({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthControllerPro authControllerPro = Get.find<AuthControllerPro>();
    final GlobalKey<FormState> _form = GlobalKey<FormState>();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
            key: _form,
            child: LayoutBuilder(
                builder: (BuildContext context , BoxConstraints constraint){
              double width = MediaQuery.of(context).size.width;
              return Center(
                child: Column(
                  children: [
                    
                    Container(
                      width: width,
                      decoration: BoxDecoration(
                        gradient: AppPallete.accentGradient,
                        borderRadius: BorderRadiusGeometry.only(bottomLeft :Radius.circular(width*0.03) ,bottomRight: Radius.circular(width*0.03)),
                      ),
                      child: Padding(
                        padding:  EdgeInsets.all(width*0.03),
                        child: Column(
                          children: [
                            CircleAvatar(
                              backgroundColor: AppPallete.black,
                              radius: width*0.08,
                              child: Icon(Icons.home_repair_service_outlined , size: width*0.06,),
                            ),
                            SizedBox(height: width*0.04,),
                            Text("Welcome Back", style: GoogleFonts.sora(fontWeight: FontWeight.bold , fontSize: width*0.07,color: AppPallete.black),),
                            SizedBox(height: width*0.03,),
                            Padding(
                              padding:  EdgeInsets.all(width*0.03),
                              child: Text("Sign into manage your home services and appointments with ease",maxLines:2,textAlign:TextAlign.center ,style: TextStyle(color: AppPallete.black, fontSize: width*0.03 , fontWeight: FontWeight.w500),),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: width*0.04,),
                    Text("Provider Login",style: GoogleFonts.sora(fontWeight: FontWeight.bold, fontSize: width*0.07,color: AppPallete.black),),
                    SizedBox(height: width*0.04,),
                    Padding(
                      padding:  EdgeInsets.all(width*0.04),
                      child: Card(
                        elevation: width*0.09,
                        color: AppPallete.white,
                        shadowColor: AppPallete.black.withOpacity(0.2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(width*0.03),
                          side: BorderSide(
                            color: AppPallete.offWhite,
                            width: width*0.01,
                            strokeAlign: 1
                          )
                        ),
                        child: Padding(
                          padding:  EdgeInsets.all(width*0.03),
                          child: Column(
                            children: [
                              Inputfieldcust(validatorCallBack: ValidationBuilder().email().build(),
                                  hintText: "Enter Your Email",
                                  nameInputField: "Email",
                                  controller: emailController , iconData: Icons.email_outlined,),
                              Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(6).maxLength(8).build(),
                                  hintText: "Enter your password", nameInputField: "Password",
                                  controller: passwordController,iconData: CupertinoIcons.lock,),
                              SizedBox(height: width*0.03,),
                              Padding(
                                padding:  EdgeInsets.all(width*0.03),
                                child: Obx(()=>
                                   ButtonCust(onPressed: () async{
                                     try{
                                    if (_form.currentState!.validate() &&
                                        authControllerPro.isLoginLoading.value==false) {
                                      await authControllerPro.LoginPro(
                                          emailController.text.trim(),
                                          passwordController.text.trim());
                                      Get.offAllNamed(RouteName.probottomnavPage);
                                      Get.snackbar("Login Succesfull" , "");
                                    }}
                                     catch(e){
                                       print(e);
                                       Get.snackbar("Invalid Credential", "Please enter a valid credential");
                                       authControllerPro.isLoginLoading.value = false;

                                     }

                                  },
                                      name: authControllerPro.isSignUpLoading.value?"...Loading": "Sign In",
                                      buttonColor: AppPallete.white,
                                      backgroundColor: AppPallete.black),
                                ),
                              ),
                              // Row(
                              //   children: [
                              //     Expanded(child: Divider( color: AppPallete.black,
                              //       thickness: width*0.005,
                              //       indent: width*0.002,)),
                              //
                              // Padding(
                              //   padding:  EdgeInsets.all(width*0.03),
                              //   child: Text("OR",style: TextStyle(color: AppPallete.black, fontSize: width*0.03,fontWeight: FontWeight.w500),),
                              // ),
                              // Expanded(child: Divider( color: AppPallete.black,
                              //   thickness: width*0.005,
                              //   endIndent: width*0.002,))
                              //   ],
                              // ),
                              //
                              // SizedBox(height: width*0.03,),
                              // Padding(
                              //   padding:  EdgeInsets.all(width*0.02),
                              //   child: Container(
                              //     decoration: BoxDecoration(
                              //       borderRadius: BorderRadiusGeometry.circular(width*0.03),
                              //       border: Border.all(
                              //         color: AppPallete.borderColor,
                              //         strokeAlign: 1,
                              //         width: width*0.002,
                              //       )
                              //     ),
                              //     child: Padding(
                              //       padding:  EdgeInsets.all(width*0.035),
                              //       child: Row(
                              //         mainAxisAlignment: MainAxisAlignment.center,
                              //         crossAxisAlignment: CrossAxisAlignment.center,
                              //         children: [
                              //           Icon(Icons.g_mobiledata ,size: width*0.07,color: AppPallete.royalBlue,),
                              //           Text("Sign In With Google",style: TextStyle(color: AppPallete.black, fontWeight: FontWeight.w500, fontSize: width*0.04),),
                              //         ],
                              //       ),
                              //     ),
                              //   ),
                              // )
                            ],
                          ),

                        ),
                      ),
                    ),
                    SizedBox(height: width*0.03,),
                    Richtextcust(firstLine: "Don't have an account ? ", nav: "Sign up",
                        onPressed: (){
                      Get.offAllNamed(RouteName.signupProPage);
                        }),
                    SizedBox(height: width*0*02,),
                    Padding(
                      padding:  EdgeInsets.only(left: width*0.3 ,right: width*0.03 ,top: width*0.03),
                      child: ButtonCust(onPressed: (){
                        Get.offAllNamed(RouteName.logincustPage);
                      },
                          name: "Customer ?",
                          buttonColor: AppPallete.white,
                          backgroundColor: AppPallete.black,
                        iconData: CupertinoIcons.person,
                        iconColor: AppPallete.skyBlue,
                      ),
                    )
                    
                  ],
                ),
              );
            
            })),
      ),
    );
  }
}
