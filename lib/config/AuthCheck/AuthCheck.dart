import 'package:fixora/route/RouteName.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get/get.dart';
class Authcheck extends StatefulWidget {
  const Authcheck({super.key});

  @override
  State<Authcheck> createState() => _AuthcheckState();
}

class _AuthcheckState extends State<Authcheck> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      checkUser();
    });
  }

  void checkUser(){
    final session = Supabase.instance.client.auth.currentSession;
    print(session);

    if(session == null){
      Get.offAllNamed(RouteName.logincustPage);
      return;
    }
    if(session.user.emailConfirmedAt == null){
      Get.offAllNamed(RouteName.verifyemailcustPage);
      return;
    }

    final role = session.user.userMetadata?['role'];
    
    if(role == "customer"){
      Get.offAllNamed(RouteName.custbottomnavPage);
    }
    else if(role == "provider"){
      Get.offAllNamed(RouteName.probottomnavPage);
    }
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(child: CircularProgressIndicator(),),
    );
  }
}
