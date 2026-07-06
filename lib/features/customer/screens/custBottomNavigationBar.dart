import 'package:fixora/features/customer/controller/CustServiceController.dart';
import 'package:fixora/features/customer/screens/CustProviderList.dart';
import 'package:fixora/features/customer/screens/custHome.dart';
import 'package:fixora/features/customer/screens/custNotificationPage.dart';
import 'package:fixora/features/customer/screens/custProfilePage.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:fixora/features/customer/controller/custHomeController.dart';
import 'package:get/get.dart';

class Custbottomnavigationbar extends StatelessWidget {
   Custbottomnavigationbar({super.key});

  final CustHomeController custHomeController = Get.put(CustHomeController());

  @override
  Widget build(BuildContext context) {
    final pages = [
      Custhome(),
      Custproviderlist(),
      Custnotificationpage(),
      Custprofilepage()
    ];
    return Obx(()=>
    Scaffold(
      body: pages[custHomeController.myIndex.value],
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: custHomeController.myIndex.value,
          onTap: (index)async{
            if(index ==1){
              await Get.find<Custservicecontroller>().loadAllServiceData();
            }
            custHomeController.myIndex.value = index;
          },
          selectedIconTheme: IconThemeData(color: AppPallete.accent ),
          selectedLabelStyle: TextStyle(color: AppPallete.accentSoft),
        unselectedIconTheme: IconThemeData(color: AppPallete.black),
        unselectedLabelStyle: TextStyle(color: AppPallete.black),
          items:[ BottomNavigationBarItem(icon: Icon(Icons.home), label:  "Home",) ,
            BottomNavigationBarItem(icon: Icon(Icons.home_repair_service_outlined ,), label: "Services"),
          BottomNavigationBarItem(icon: Icon(Icons.notification_add_outlined) , label: "Notify"),
            BottomNavigationBarItem(icon: Icon(Icons.account_circle_outlined) , label: "Profile")
          ] ,
      ),
    )
    );
  }
}
