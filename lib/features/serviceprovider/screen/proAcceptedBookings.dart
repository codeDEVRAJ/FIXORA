import 'package:fixora/features/customer/screens/widgets/HomePageWidget/categoriesBox.dart';
import 'package:fixora/features/serviceprovider/controller/proBookingController.dart';
import 'package:fixora/features/serviceprovider/screen/widget/Proacceptedbookingwidgets/jobsCards.dart';
import 'package:fixora/features/serviceprovider/screen/widget/Proacceptedbookingwidgets/weekContainer.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
class Proacceptedbookings extends StatelessWidget {
  final ProBookingController proBookingController = Get.find<ProBookingController>();
   Proacceptedbookings({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppPallete.white,
        elevation: width*0.03,
        title: Row(
          children: [
            Text("Bookings" ,style: TextStyle(color: AppPallete.black  , fontWeight: FontWeight.bold , fontSize: width*0.04),),
            Spacer(),
            CircleAvatar(
              radius: width*0.06,
              backgroundColor: AppPallete.white,
              child: Icon(Icons.search , size: width*0.04 ,color: AppPallete.black ,),
            )
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(width*0.02),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              SizedBox(
                height: width*0.24,
                child: ListView.builder(
                    itemCount: proBookingController.weekList.length,
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemBuilder: (context , index){
                      final weeklist = proBookingController.weekList[index];
                  return  Padding(
                    padding:  EdgeInsets.only(left : width*0.01,right: width*0.01),
                    child: Obx(()=>
                       Weekcontainer(weekday: weeklist.dayName,
                          isSelectedDate: proBookingController.isSelectedIndex.value == index,
                          date: weeklist.day , onPressed : (){
                        proBookingController.isSelectedIndex.value =index;
                        proBookingController.selectedDate.value = weeklist.date;


                      }),
                    ),
                  );
                }),
              ) ,
              SizedBox(height: width*0.03,) ,
              SizedBox(
                width: width,
                child: ListView.builder(
                    itemCount:1,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context , index){
                      return   Jobscards(cust_name: "devraj",
                          cust_photourl: "https://tse1.explicit.bing.net/th/id/OIP.PayGGiKNf4wAmxKYA99OFgHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3",
                          price: "500",
                          Title: "Full Home cleaning",
                          cust_add: "482 bel air dr , west austin",
                          cust_phone: "1255621345", Time: "02:00 PM" , date : "12-09-2025");

                }),
              )  ,
              SizedBox(height: width*0.03,) ,
               Padding(
                     padding:  EdgeInsets.all(width*0.02),
                     child: Text("All Bookings" ,style: TextStyle(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.bold),),
                   )  ,
             ListView.builder(
                 physics: NeverScrollableScrollPhysics(),
                 shrinkWrap: true,
                 itemCount: 2,
                 itemBuilder: (context , index){
               return Jobscards(date: "12-2-2022", cust_name: "Pratham",
                   cust_photourl: "https://th.bing.com/th/id/OIG3.Xu3GxNfC1gMKLh7G5KuC?r=0&o=5&dpr=1.3&pid=ImgGn",
                   price: "450",
                   Title: "Full House repairing",
                   cust_add: "ABD chowk sdd building",
                   cust_phone: "2124123412",
                   Time: "04:00 PM");
             })


            ],
          ),
        ),
      ),
    );
  }
}
