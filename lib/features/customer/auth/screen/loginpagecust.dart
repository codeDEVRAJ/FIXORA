import 'package:fixora/features/customer/auth/controller/AuthController.dart';
import 'package:fixora/features/customer/auth/screen/widget/buttonCust.dart';
import 'package:fixora/features/customer/auth/screen/widget/inputfieldCust.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:form_validator/form_validator.dart';
class Loginpagecust extends StatelessWidget {
   Loginpagecust({super.key});
   final GlobalKey<FormState> _form = GlobalKey<FormState>();
final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();
final AuthController authController = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _form,
          child: LayoutBuilder(
            builder: (BuildContext context ,BoxConstraints constraints ) {
              double width = MediaQuery.of(context).size.width;
              return
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: width,
                        decoration: BoxDecoration(
                          gradient: AppPallete.blueGradient,
                          borderRadius: BorderRadius.only(bottomRight: Radius.circular(width *0.03) , bottomLeft: Radius.circular(width *0.03))
                        ),
                        child: Padding(
                          padding:  EdgeInsets.only(top: width*0.07),
                          child: Column(
                            children: [
                                              CircleAvatar(
                          backgroundColor: AppPallete.black,
                          radius: width*0.08,
                          child: Icon(Icons.cleaning_services, size: width * 0.07,
                            color: AppPallete.white,),
                                              ),
                                              SizedBox(height: width*0.04,) ,
                                              Text("Welcome Back" , style: GoogleFonts.sora(
                          color: AppPallete.black , fontWeight: FontWeight.bold ,
                          fontSize: width*0.06
                                              ),),
                                              SizedBox(height: width*0.04,) ,
                                              Padding(
                                                padding:  EdgeInsets.only(left: width*0.1, right: width*0.1),
                                                child: Text("Sign in to Manage your home services and appointments with ease" ,textAlign: TextAlign.center, maxLines: 3,softWrap : true , style: TextStyle(color: AppPallete.textPrimary , fontSize: width*0.03 , fontWeight: FontWeight.w500),),
                                              ) ,
                              SizedBox(height: width*0.04,)
                            ],
                          ),
                        ),
                      )  ,
                      SizedBox(height: width*0.03,),

                      Text("Customer Login" , style: GoogleFonts.sora(
                        fontWeight: FontWeight.bold ,
                        fontSize: width*0.06 ,
                        color: AppPallete.black

                      ),) ,
                      SizedBox(height: width*0.03,),
                      Padding(
                        padding:  EdgeInsets.only(left: width*0.03  , right: width*0.03),
                        child: Card(
                          margin: EdgeInsets.symmetric(
                            horizontal: width*0.03  ,
                            vertical: width*0.02
                          ),

                          elevation: width*0.5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(width*0.05) ,
                          ),

                          shadowColor: AppPallete.black.withOpacity(0.5),
                          color: AppPallete.white,
                          surfaceTintColor: AppPallete.white,                        child: Padding(
                            padding:  EdgeInsets.all(width*0.05),
                            child: Column(
                              children: [
                                Inputfieldcust(validatorCallBack: ValidationBuilder().email().build(),
                                    hintText: "Enter Your Email",
                                    nameInputField: "Email", controller: emailController , iconData: Icons.email_outlined) ,
                                Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(6).maxLength(8).build(),
                                    hintText: "Enter Your Password",
                                    nameInputField: "Password",
                                    controller: passwordController ,
                                iconData: Icons.password,
                                  isObsecure: true,
                                ) ,

                                SizedBox(height: width*0.06,) ,
                                Padding(
                                  padding:  EdgeInsets.only(left: width*0.06 , right: width*0.06),
                                  child: Obx(()=>
                                     ButtonCust(onPressed: ()async{
                                       try {
                                         if (_form.currentState!.validate() &&
                                             authController.isLoginLoading
                                                 .value == false) {
                                          await authController.login(
                                               emailController.text.trim(),
                                               passwordController.text.trim());
                                           Get.offAllNamed(
                                               RouteName.custbottomnavPage);
                                         }
                                       }catch(e){
                                         Get.snackbar("Invalid Credentials", "Please enter a valid email or password");
                                         authController.isLoginLoading.value = false;
                                       }
                                    },
                                        name:authController.isLoginLoading.value ? "...Loading" : "Sign In",
                                        buttonColor: AppPallete.white,
                                        backgroundColor: AppPallete.indigo),
                                  ),
                                ) ,
                                //
                                // Row(
                                //   children: [
                                //     Expanded(
                                //         child: Divider(thickness: width*0.005 ,color: AppPallete.black , indent: width*0.02,)),
                                //     Padding(
                                //       padding: EdgeInsets.all(width*0.02) ,
                                //       child: Text("OR " ,style: TextStyle(color: AppPallete.black, fontSize: width*0.025 , fontWeight: FontWeight.w500),),
                                //     ) ,
                                //     Expanded(child: Divider(
                                //       color: AppPallete.black,
                                //       thickness: width*0.005,
                                //       endIndent: width*0.002,
                                //     ))
                                //
                                //   ],
                                // ) ,
                                //
                                // SizedBox(height:width*0.03,),
                                //
                                // Container(
                                //   decoration: BoxDecoration(
                                //     borderRadius: BorderRadius.circular(width*0.04) ,
                                //     border: Border.all(
                                //       style: BorderStyle.solid ,
                                //       strokeAlign: BorderSide.strokeAlignCenter ,
                                //       color: AppPallete.gray,
                                //       width: width*0.001
                                //     )
                                //
                                //   ),
                                //   child: Padding(
                                //     padding:  EdgeInsets.all(width*0.03),
                                //     child: Row(
                                //       mainAxisAlignment: MainAxisAlignment.center,
                                //       children: [
                                //         Icon(Icons.zoom_in_map_rounded , size: width*0.06, color: AppPallete.primary,) ,
                                //         SizedBox(width: width*0.02,) ,
                                //         Text("Sign In With Google" , style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.w600 ,fontSize: width*0.04),)
                                //
                                //         ],
                                //     ),
                                //   )
                                // )
                              ],
                            ),
                          ),
                        ),
                      ),


                      SizedBox(height: width*0.05,) ,
                      Text("Don't have an account ?" ,style:TextStyle(color: AppPallete.textHint , fontSize: width*0.03  , fontWeight: FontWeight.w500),) ,
                      SizedBox(height: width*0.03,)  ,
                      InkWell(
                        onTap: (){
                          Navigator.pushNamed(context, RouteName.signupcustomerPage);
                        },
                          child: Text("Sign Up Now" , style: TextStyle(color: AppPallete.coralRed , fontWeight: FontWeight.w600  , fontSize: width*0.03),)) ,
                      SizedBox(height: width*0.08,) ,

                      Padding(
                        padding:  EdgeInsets.fromLTRB(width*0.4, width*0.05, width*0.04, 0),
                        child: ButtonCust(onPressed: (){
                          Get.toNamed(RouteName.signupProPage);
                        },
                            name: "Provider ?",
                            buttonColor: AppPallete.white, backgroundColor: AppPallete.black ,iconData: Icons.home_repair_service_outlined,iconColor: AppPallete.skyBlue,),
                      )


                    ],
                  ),
                );
            }
          ),
        ),
      ),
    );
  }
}
