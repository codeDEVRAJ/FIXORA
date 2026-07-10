import 'package:fixora/features/serviceprovider/controller/prohomeController.dart';
import 'package:fixora/features/serviceprovider/screen/HomePro.dart';
import 'package:fixora/features/serviceprovider/screen/proAcceptedBookings.dart';
import 'package:fixora/features/serviceprovider/screen/proprofilepage.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class Probottomnavigation extends StatelessWidget {
  final ProHomeController proHomeController = Get.put(ProHomeController());
   Probottomnavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      Homepro(),
      Proacceptedbookings(),
      Proprofilepage()
    ];
    return Obx(()=>
       Scaffold(
        body: pages[proHomeController.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: proHomeController.currentIndex.value,
            onTap: (index){
              proHomeController.currentIndex.value = index;
            },
            selectedIconTheme: IconThemeData(color: AppPallete.accent),
            selectedLabelStyle: TextStyle(color: AppPallete.accent),
            unselectedItemColor: AppPallete.textHint,
            unselectedIconTheme: IconThemeData(color: AppPallete.textHint),
            items: [BottomNavigationBarItem(icon: Icon(Icons.home ) ,label: "Home"),
              BottomNavigationBarItem(icon: Icon(CupertinoIcons.calendar_circle),label: "Bookings") ,
              BottomNavigationBarItem(icon: Icon(Icons.person_outline),label: "Profile")
            ])

      ),
    );
  }
}
