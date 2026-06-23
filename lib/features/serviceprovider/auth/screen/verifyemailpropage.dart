import 'package:fixora/features/customer/screens/widgets/HomePageWidget/betterButton.dart';
import 'package:fixora/features/serviceprovider/auth/controller/authControllerPro.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase/supabase.dart';
class Verifyemailpropage extends StatelessWidget {
   Verifyemailpropage({super.key});

  @override
  Widget build(BuildContext context) {
    final List args = Get.arguments;
    final String emailAdd = args[0];
    final String password = args[1];
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            Container(
              height: width*0.1,
                width: width*0.1,
                decoration: BoxDecoration(
                  color: AppPallete.black,
                  borderRadius: BorderRadius.circular(width*0.03),
                ),
                child: Padding(
                  padding:  EdgeInsets.all(width*0.01),
                  child: Icon(Icons.home_repair_service_outlined,size: width*0.08,),
                )) ,
            SizedBox(width: width*0.03,) , 
            Text("Fixora",style: GoogleFonts.sora(fontSize: width*0.06, fontWeight: FontWeight.bold , color: AppPallete.black),) ,
            
          ],
        ),
        centerTitle: true,
      ),
      
      body: SingleChildScrollView(
        child: Center(
          child:Padding(
            padding:  EdgeInsets.all(width*0.05),
            child: Column(
              children: [

                LayoutBuilder(
                  builder: (BuildContext context , BoxConstraints constraint){
                    final mWidth= constraint.maxWidth;
                    return SizedBox(
                      width: mWidth*0.95,
                      child: Card(
                        color: AppPallete.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(mWidth*0.03)),
                        elevation: mWidth*0.03,
                        shadowColor: AppPallete.black.withOpacity(0.2),
                        child: Padding(
                          padding:  EdgeInsets.all(mWidth*0.03),
                          child: Column(
                            children: [
                              Padding(
                                padding:  EdgeInsets.only(top: mWidth*0.1),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppPallete.black,
                                    borderRadius: BorderRadiusGeometry.circular(mWidth*0.03),
                                    boxShadow: [BoxShadow(
                                      color: AppPallete.black.withOpacity(0.2) ,
                                      spreadRadius: mWidth*0.02,
                                      blurRadius: mWidth*0.02
                                    )]
                                  ),
                                  child: Padding(
                                    padding:  EdgeInsets.all(mWidth*0.03),
                                    child: Icon(Icons.email_outlined,size: mWidth*0.2,color: AppPallete.white,),
                                  ),
                                ),
                              ),

                              SizedBox(height: mWidth*0.02,),
                              Text("Verify your email",textAlign: TextAlign.center,softWrap: true, style: GoogleFonts.sora(color: AppPallete.black , fontWeight: FontWeight.bold, fontSize: mWidth*0.05),) ,
                              SizedBox(height: mWidth*0.02,),
                              Padding(
                                padding:  EdgeInsets.only(left: width*0.05 ,right: width*0.05),
                                child: Text("We've have sent a verification link to ${emailAdd} please open your email and click the link", textAlign : TextAlign.center, softWrap : true, style: TextStyle(color:AppPallete.textHint , fontSize: mWidth*0.04,fontWeight: FontWeight.w500),),
                              ),
                              SizedBox(height: width*0.04,) ,
                              Padding(
                                padding:  EdgeInsets.all(mWidth*0.05),
                                child: Betterbutton(fs: mWidth*0.03,
                                    extPad:width*0.02,
                                    onPressed: ()async{try {
                                      final response =await Supabase.instance.client.auth.signInWithPassword(
                                          email: emailAdd,
                                          password: password);
                                      if(response.session?.user.emailConfirmedAt !=null){
                                        Get.offAllNamed(RouteName.authcheckPage);
                                      }else{
                                        Get.snackbar("Verify Email", "Please check verify your email." ,snackPosition: SnackPosition.BOTTOM , colorText: AppPallete.white , backgroundColor: AppPallete.black, duration: Duration(seconds: (2)));
                                      }
                                    }catch(e){
                                      print(e);
                                      return;
                                    }
                                    },
                                    h: mWidth*0.1,
                                    pad: mWidth*0.03,
                                    ele: mWidth*0.03,
                                    br: mWidth*0.03,
                                    name: "Verified !!!",
                                    backgroundColor: AppPallete.black,
                                    foregroundColor: AppPallete.white,
                                    w: mWidth),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },

                ),
                SizedBox(height: width*0.3,) ,
                Text("Change email address",softWrap: true, style: TextStyle(color: AppPallete.black , fontWeight: FontWeight.bold),),
                SizedBox(height: width*0.1,),
                Container(
                  decoration: BoxDecoration(
                    color: AppPallete.textHint.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(width*0.03),

                  ),
                  child: Padding(
                    padding: EdgeInsets.all(width*0.04),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding:  EdgeInsets.all(width*0.03),
                          child: Icon(Icons.info_outline, size: width*0.08,color: AppPallete.black ,),
                        ),
                        SizedBox(width: width*0.03,),
                        Expanded(child: Text("Didn't receive the email ? Check your spam folder or wait a few minutes" ,softWrap: true, textAlign: TextAlign.start, style: TextStyle(color: AppPallete.textHint , fontWeight :FontWeight.w500, fontSize: width*0.04),))

                      ],
                    ),
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
