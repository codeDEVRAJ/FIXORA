import 'dart:ui';

import 'package:fixora/features/serviceprovider/model/AddServiceModelpro.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get/get.dart';
class ProAddServiceApi {
   final SupabaseClient supabaseClient ;
  ProAddServiceApi(this.supabaseClient);

  Future<Addservicemodelpro?> Addservice(String title , String category , String desc  , String price  , String duration  ,
      String operating_area , int available_days ,String start_time , String end_time , String tags , String phone_no )async{
    final session = supabaseClient.auth.currentSession;
    if(session == null){
      await supabaseClient.auth.signOut();
    }
    else {
      final user = supabaseClient.auth.currentUser;
      if(user == null){
        return null;
      }else {
       final data =  await supabaseClient.from('services').insert({
         'provider_id': user.id,
         'serv_title' : title ,
         'serv_category' : category ,
         'serv_description' : desc  ,
         'price'  : price ,
         'est_duration'  : duration ,
         'operating_area' : operating_area ,
         'available_days' : available_days ,
         'start_time' : start_time ,
         'end_time' : end_time  ,
         'service_tags' : tags ,
         'phone_no' :phone_no
       }).select().single();
       if(data.isEmpty) {
        Get.snackbar("Missing fields", "Please fill all the filleds to submit your service" ,snackPosition: SnackPosition.TOP , backgroundColor: AppPallete.white , colorText: AppPallete.black , duration: Duration(seconds: 3));
        return null;
               }else{
         return Addservicemodelpro.fromJson(data);
       }
      }
      
    }

  }
Future<List<Addservicemodelpro>?> getServicesData() async{
    final session = supabaseClient.auth.currentSession;
    if(session != null){
      final user = supabaseClient.auth.currentUser;
      if(user != null){
        final response = await supabaseClient.from('services').select().eq("provider_id", user.id);
        if(response.isEmpty){
          return [];
        }
        return response.map((e) => Addservicemodelpro.fromJson(e)).toList();
      }
    }
}


}