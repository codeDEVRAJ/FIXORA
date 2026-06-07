import 'package:fixora/features/customer/auth/screen/widget/buttonCust.dart';
import 'package:fixora/features/serviceprovider/auth/controller/authControllerPro.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:supabase/supabase.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get/get.dart';
class Homepro extends StatelessWidget {
  const Homepro({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthControllerPro authControllerPro = Get.put(AuthControllerPro());
    return Scaffold(
      body: SingleChildScrollView(

        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              child: ButtonCust(
                onPressed: () async{
                  await authControllerPro.SignOutPro();
                  Get.offAllNamed(RouteName.loginproPage);
                },
                name: "Logout",
                buttonColor: AppPallete.white,
                backgroundColor: AppPallete.black,
              )
            ),
          ),
        ),
      ),
    );
  }
}
