import 'package:fixora/config/AuthCheck/AuthCheck.dart';
import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
class Verifyemailcustpage extends StatelessWidget {

   Verifyemailcustpage({super.key });

  @override
  Widget build(BuildContext context) {
    final List args = Get.arguments;
    final String emailAddress = args[0];
    final String password = args[1];
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(child:  Icon(Icons.home_repair_service_outlined, size: width*0.05,color: Colors.white,) ,radius: width*0.06 ,backgroundColor: AppPallete.black,) ,
            SizedBox(width: width*0.02,),
            Text("Fixora", style: GoogleFonts.sora(fontSize: width*0.08, fontWeight: FontWeight.bold , color: AppPallete.black),) ,
          ],
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(width*0.05),
          child: Column(
            children: [

              SizedBox(
                width: width,
                child: Card(
                  elevation: width*0.03,
                  color: AppPallete.white,shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(width*0.02)
                ),
                  shadowColor: AppPallete.black.withOpacity(0.2),
                  child: Padding(
                    padding:  EdgeInsets.all(width*0.04),
                    child: Column(
                      children: [
                        Padding(
                          padding:  EdgeInsets.only(top: width*0.05),
                          child: Container(
                            height: width*0.2,
                            width: width*0.2,
                            decoration: BoxDecoration(
                              color: AppPallete.black ,
                              borderRadius: BorderRadius.circular(width*0.04),
                              boxShadow: [BoxShadow(
                                color: AppPallete.black.withOpacity(0.2) ,
                                spreadRadius: width*0.01 ,
                                blurRadius: width*0.01
                              )]
                            ),
                            child: Icon(Icons.email_outlined, size: width*0.1,color: AppPallete.white,),

                          ),

                        ),
                        SizedBox(width: width*0.03,) ,
                        Padding(
                          padding:  EdgeInsets.all(width*0.05),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,

                            children: [
                              Text("Verify your email",overflow :TextOverflow.ellipsis, style: GoogleFonts.sora(color: AppPallete.black , fontWeight: FontWeight.bold , fontSize: width*0.06),),

                          SizedBox(width: width*0.05,),
                          Text("📧 Verify Your Email We've sent a verification link to:${emailAddress} Please open your inbox and click the verification link.Once verified, return to the app." , textAlign:TextAlign.center,overflow :TextOverflow.ellipsis, maxLines : 6 ,style: TextStyle(color: AppPallete.textHint, fontSize: width*0.04, fontWeight:FontWeight.w500 ),)
                            ],
                          ),
                        ) ,
                        SizedBox(height: width*0.05,)  ,
                        Betterbutton(fs: width*0.05,

                            extPad:width*0.02,
                            onPressed: ()async{
                          try {
                            final response = await Supabase.instance.client.auth
                                .signInWithPassword(
                                email: emailAddress,
                                password: password);
                            if (response.session?.user.emailConfirmedAt !=
                                null) {
                              Get.offAllNamed(RouteName.authcheckPage);
                            }else{
                              Get.snackbar("Verify Email", "Please check verify your email." ,snackPosition: SnackPosition.BOTTOM , colorText: AppPallete.white , backgroundColor: AppPallete.black, duration: Duration(seconds: (2)));
                            }
                          }catch(e){
                            print(e);
                            return;
                          }
                            },
                            h: width*0.15,
                            pad: width*0.03,
                            ele: width*0.03,
                            br: width*0.03,
                            name: "Verified !!",
                            backgroundColor: AppPallete.black,
                            foregroundColor: AppPallete.white,
                            w: width*0.3)
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: width*0.05,),
              TextButton(onPressed: (){},
                  child: Text("Change email address" ,style: GoogleFonts.poppins(fontSize: width*0.04, fontWeight: FontWeight.bold , color: AppPallete.black ),))  ,
              SizedBox(height: width*0.03,) ,
              Container(
                height: width*0.2,
                width: width,
                decoration: BoxDecoration(
                  color: AppPallete.textHint.withOpacity(0.1) ,
                  borderRadius: BorderRadius.circular(width*0.03) ,
                ),
                child: Padding(
                  padding:  EdgeInsets.all(width*0.03),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline, size: width*0.08,color: AppPallete.black,) ,
                      SizedBox(width: width*0.02,) ,
                      Expanded(child: Text("Didn't recieve the email? Check you spam folder or wait a few minutes " , textAlign: TextAlign.start,overflow: TextOverflow.ellipsis,maxLines: 3 ,style: TextStyle(color: AppPallete.black.withOpacity(0.8) ,fontWeight: FontWeight.w500 , fontSize: width*0.04),))

                    ],
                  ),
                ),
              ),
              SizedBox(height: width*0.2,) ,
              Betterbutton(fs: width*0.04,

                  extPad:width*0.02,
                  onPressed: (){
                Get.offAllNamed(RouteName.logincustPage);
                  },
                  h: width*0.15,
                  pad: width*0.03,
                  ele: width*0.04,
                  br: width*0.03,
                  name: "Back To Login ? ",
                  backgroundColor: AppPallete.textHint.withOpacity(0.2),
                  foregroundColor: AppPallete.black, w: width*0.5)

            ],
          ),
        ),
      ),
    );
  }
}
