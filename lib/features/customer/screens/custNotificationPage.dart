import 'package:fixora/features/customer/screens/widgets/CustNotificationWidget/NotificationCard.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class Custnotificationpage extends StatelessWidget {
  const Custnotificationpage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text("Notifications", style: GoogleFonts.sora(fontWeight: FontWeight.bold , fontSize: width*0.05 , color: AppPallete.black),) ,
            SizedBox(width: width*0.02,) ,
            Container(
              decoration: BoxDecoration(
                color: AppPallete.skyBlue.withOpacity(0.2) ,
                borderRadius: BorderRadiusGeometry.circular(width*0.03)
              ),
              child: Padding(
                padding:  EdgeInsets.all(width*0.02),
                child: Text('2 NEW' ,textAlign: TextAlign.center ,style: TextStyle(color: AppPallete.royalBlue , fontSize: width*0.02 , fontWeight: FontWeight.bold),),
              ),
            ),

          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(width*0.02),
          child: Column(
            children: [
              ListView.builder(
                  itemCount: 10,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context , index){
                return Notificationcard();
              })
            ],
          ),
        ),
      ),

    );
  }
}
