import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:fixora/features/customer/auth/screen/widget/togglebutton.dart';
import 'package:google_fonts/google_fonts.dart';
class Signupcustomer extends StatelessWidget {
  const Signupcustomer({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Container(
                height: width*0.5,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(width*0.03) , bottomRight: Radius.circular(width*0.03)) ,
                  gradient: AppPallete.primaryGradient
                ),
                child:Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          child: Icon(Icons.cleaning_services , size: width*0.05,),
                          backgroundColor: AppPallete.black,
                          radius: width*0.06,
                        ) ,
                        SizedBox(width: width*0.02,) ,
                        Text("Fixora" , style: GoogleFonts.sora(color: AppPallete.onPrimary , fontWeight: FontWeight.bold , fontSize: width*0.07 ),) ,
                            
                      ],
                    ),
                    
                    SizedBox(height: width*0.02,) , 
                    Column(
                      children: [
                        Text("Create Your Account" , style: GoogleFonts.sora(color: AppPallete.black , fontSize: width*0.08 , fontWeight: FontWeight.bold),),
                        SizedBox(height: width*0.02,) , 
                        Text("Join our community of professional and users today" , style: TextStyle(color: AppPallete.gray , fontSize:  width*0.03 , fontWeight: FontWeight.normal),)
                      ],
                    )
                  ],
                ),
                
              ) ,

              SizedBox(height: width*0.08,),
              Container(
                margin: EdgeInsets.all(width*0.02),
                child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Select Your Account Type" , style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.w600 , fontSize: width*0.04),),
                    SizedBox(height: width*0.01,),
                        Togglebutton()
                  ],
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}


