import 'package:fixora/features/customer/screens/widgets/HomePageWidget/categoriesBox.dart';
import 'package:fixora/features/serviceprovider/controller/BookingCompletedController.dart';
import 'package:fixora/features/serviceprovider/controller/proBookingController.dart';
import 'package:fixora/features/serviceprovider/model/BookingCompleteModel.dart';
import 'package:fixora/features/serviceprovider/model/ProBookingAcceptModel.dart';
import 'package:fixora/features/serviceprovider/screen/widget/Proacceptedbookingwidgets/jobsCards.dart';
import 'package:fixora/features/serviceprovider/screen/widget/Proacceptedbookingwidgets/weekContainer.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
class Proacceptedbookings extends StatelessWidget {
  final ProBookingController proBookingController = Get.find<ProBookingController>();
  final BookingCompletedController bookingCompletedController = Get.put(BookingCompletedController());
   Proacceptedbookings({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop , result) async{
        if(didPop){
          await proBookingController.getAllaccBookingreq();
          await proBookingController.getAccBokingByDate(true, proBookingController.selectedDate.value);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppPallete.white,
          elevation: width*0.03,
          title:
              Text("BOOKINGS" ,style: GoogleFonts.sora(color: AppPallete.black  , fontWeight: FontWeight.bold , fontSize: width*0.05),),


        ),
        body:Obx(()=>
           proBookingController.isaccBokingLoaded.value ? Center(child: CircularProgressIndicator(),) : SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(width*0.02),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Padding(
                    padding:  EdgeInsets.only(top :width*0.04),
                    child: SizedBox(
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
                             Padding(
                               padding:  EdgeInsets.symmetric(horizontal: width*0.004),
                               child: Weekcontainer(weekday: weeklist.dayName,
                                  isSelectedDate: proBookingController.isSelectedIndex.value == index,
                                  date: weeklist.day , onPressed : (){
                                proBookingController.isSelectedIndex.value =index;
                                proBookingController.selectedDate.value = weeklist.date;
                                proBookingController.getAccBokingByDate(true, weeklist.date);

                                                           }),
                             ),
                          ),
                        );
                      }),
                    ),
                  ) ,
                  SizedBox(height: width*0.03,) ,
                  SizedBox(
                    width: width,
                    child: Obx(()=>
                       RefreshIndicator(
                         onRefresh: ()async{
                           await  proBookingController.getAccBokingByDate(true, proBookingController.selectedDate.value);
                         },
                         child: ListView.builder(
                            itemCount:proBookingController.searchedByDateList.length,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context , index){
                              final searchList = proBookingController.searchedByDateList[index];
                              return   Jobscards(cust_name: searchList.Customer?['name'] ??"Name",
                                  cust_photourl:searchList.Customer?['photolink'] ?? "https://tse1.explicit.bing.net/th/id/OIP.PayGGiKNf4wAmxKYA99OFgHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3",
                                  price: searchList.services?['price'] ??"00",
                                  Title: searchList.services?['serv_title'] ??"Service",
                                  cust_add: searchList.Customer?['address'] ??"Address",
                                  cust_phone: searchList.Customer?['phone'] ??"phone number",
                                  Time:searchList.serv_time?? "00:00 PM" , date :DateFormat('dd-MM-yyyy').format(searchList.serv_date) ?? "date",
                                onPressed1: ()async{
                                try {
                                  proBookingController.isBookingStatusUpdated.value
                                      ? null:
                                  await proBookingController.UpdateStatus(
                                      searchList.id!);
                                }catch(e){
                                  print(e);
                                }
                                },
                              onPressed2: ()async{
                                try{ proBookingController.isBookingCompletedStatus.value
                                    ? null:
                                  await bookingCompletedController.workCompleted(BookingCompleteModel(
                                      booking_acc_id: searchList.id!,
                                      customer_id: searchList.Customer?['id'],
                                      provider_id: searchList.Provider?['id'],
                                      service_id: searchList.services?['id'],
                                      complete: true,
                                      price: int.parse(searchList.services!['price'].toString()),
                                      date:  DateTime.now(),
                                  ));
                                  await proBookingController.WorkCompleted(searchList.id!);
                                }catch(e){
                                  print(e);
                                  Get.snackbar("Issue", "Internal issue");
                                }

                              },
                              );

                                           }),
                       ),
                    ),
                  )  ,
                  SizedBox(height: width*0.03,) ,
                   Padding(
                         padding:  EdgeInsets.all(width*0.02),
                         child: Text("All Bookings" ,style: TextStyle(color: AppPallete.gray , fontSize: width*0.04 , fontWeight: FontWeight.bold),),
                       )  ,
                 Obx(()=>
                    RefreshIndicator(
                      onRefresh: ()async{
                        await proBookingController.getAllaccBookingreq();
                      },
                      child:  ListView.builder(
                         physics: NeverScrollableScrollPhysics(),
                         shrinkWrap: true,
                         itemCount: proBookingController.AccBookingList.length,
                         itemBuilder: (context , index){
                           final accBook = proBookingController.AccBookingList[index];
                       return
                               Jobscards(date: DateFormat('dd-MM-yyy').format(accBook.serv_date),
                                   cust_name: accBook.Customer?['name'] ?? "",
                             cust_photourl: accBook.Customer?['photolink'] ?? "https://th.bing.com/th/id/OIG3.Xu3GxNfC1gMKLh7G5KuC?r=0&o=5&dpr=1.3&pid=ImgGn",
                             price: accBook.services?['price'] ?? "00",
                             Title: accBook.services?['serv_title'] ??"Service",
                             cust_add:accBook.Customer?['address'] ?? "Address",
                             cust_phone: accBook.Customer?['phone'],
                             Time: accBook.serv_time ?? "00:00 AM",
                               onPressed1: ()async{
                                 try {
                                   proBookingController.isBookingStatusUpdated.value
                                       ? null:
                                   await proBookingController.UpdateStatus(
                                       accBook.id!);
                                 }catch(e){
                                   print(e);
                                 }
                               },
                                 onPressed2: ()async{
                                   try{ proBookingController.isBookingCompletedStatus.value
                                       ? null:
                                     await bookingCompletedController.workCompleted(BookingCompleteModel(
                                       booking_acc_id: accBook.id!,
                                       customer_id: accBook.Customer?['id'],
                                       provider_id: accBook.Provider?['id'],
                                       service_id: accBook.services?['id'],
                                       complete: true,
                                       price: int.parse(accBook.services!['price'].toString()),
                                       date:  DateTime.now(),
                                     ));
                                     await proBookingController.WorkCompleted(accBook.id!);
                                   }catch(e){
                                     print(e);
                                     Get.snackbar("Issue", "Internal issue");
                                   }
                                 },
                               );
                                     }),
                    ),
                 )


                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
