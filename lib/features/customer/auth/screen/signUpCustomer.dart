import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:fixora/features/customer/auth/screen/widget/togglebutton.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:form_validator/form_validator.dart';
import 'package:fixora/features/customer/auth/screen/widget/inputfieldCust.dart';
class Signupcustomer extends StatelessWidget {
  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController cpasswordController = TextEditingController();
  final TextEditingController photolinkController = TextEditingController();
  final TextEditingController addresscontroller = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();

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
                                child: Icon(
                                  Icons.cleaning_services, size: width * 0.05,),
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
          
                    SizedBox(height: width * 0.08,),
                   Text("Customer Sign Up" , style: GoogleFonts.poppins(
                     fontSize: width*0.06 ,
                     fontWeight: FontWeight.bold ,
                     shadows: [BoxShadow(
                       color: AppPallete.black.withOpacity(0.02) ,
                       spreadRadius: width*0.01
                     )],

                   ),),
                    
                    SizedBox(height: width*0.03,) , 
                    Padding(padding: EdgeInsets.all(width*0.02) , 
                    child:Container(

                      decoration: BoxDecoration(
                        color: AppPallete.primaryLight
                      ),
                      child: Padding(
                        padding:  EdgeInsets.all(width *0.03),
                        child: Column(
                          children: [
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(2).maxLength(10).build(), hintText: "Enter Your Name",
                                nameInputField: "Name", controller: nameController) ,

                            Inputfieldcust(validatorCallBack: ValidationBuilder().email().build(), hintText: "Enter Your Email",
                                nameInputField: "Email", controller: emailController),
                            Inputfieldcust(validatorCallBack: ValidationBuilder().required().regExp(RegExp(r'^[0-9]{10}$'), "Enter Valid Phone Number").build(), hintText: "Enter Your Phone Number",
                                nameInputField: "Phone Number", controller: phoneNumberController) ,
                            Inputfieldcust(validatorCallBack: ValidationBuilder().minLength(6).maxLength(8).build(), hintText: "Enter Your Password",
                                nameInputField: "Password", controller: passwordController)
                          ],
                        ),
                      ),
                    )
                    )
                    
                    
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


