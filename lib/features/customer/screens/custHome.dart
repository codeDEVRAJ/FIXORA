import 'package:fixora/features/customer/screens/widgets/HomePageWidget/SearchFieldForCustomer.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Custhome extends StatelessWidget {
  const Custhome({super.key});

  @override
  Widget build(BuildContext context) {
    double width= MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Padding(
          padding:  EdgeInsets.only(left: width*0.02, right: width*0.02),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              CircleAvatar(
                backgroundColor: AppPallete.orange,
                radius: width*0.05,
                backgroundImage: NetworkImage("https://tse1.explicit.bing.net/th/id/OIP.tcEjr6Iaj5yoh2by2XB2LQHaHa?rs=1&pid=ImgDetMain&o=7&rm=3"),
              ),
              SizedBox(width: width*0.02,),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("WELCOME BACK" ,style: TextStyle(color: AppPallete.textSecondary, fontSize: width*0.03 ,fontWeight: FontWeight.w700),),
                    SizedBox(height: width*0.01,),
                    Text("Hi , Devraj! 👏",style: GoogleFonts.sora(color: AppPallete.black, fontWeight: FontWeight.w900 , fontSize: width*0.04),)
                  ],
                ),

              Spacer(),

                  Padding(
                    padding:  EdgeInsets.only(right: width*0.04),
                    child: CircleAvatar(
                      backgroundColor: AppPallete.white,
                      radius: width*0.05,
                      child: Icon(Icons.notifications_outlined , size: width*0.04,color: AppPallete.black,),
                    ),
                  ),
                  SizedBox(width: width*0.02,),
                  Padding(
                    padding:  EdgeInsets.only(right: width*0.04),
                    child: CircleAvatar(
                      backgroundColor: AppPallete.white,
                      radius: width*0.05,
                      child: Icon(Icons.home_repair_service_outlined ,size: width*0.03,color: AppPallete.black,),
                    ),
                  )
              ]),
        )
      ),
      body: SingleChildScrollView(
        child: LayoutBuilder(builder: (BuildContext context , BoxConstraints constraint){
          return Center(
            child: Padding(
              padding:  EdgeInsets.all(width*0.03),
              child: Column(
                children: [
                  Searchfieldforcustomer(),

                ],
              ),
            ),
          );
        }),
      )
    );
  }
}
