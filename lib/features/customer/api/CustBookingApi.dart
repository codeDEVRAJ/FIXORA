import 'package:fixora/features/customer/model/custBookingModel.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CustBookingApi{
  late final SupabaseClient supabaseClient;
  CustBookingApi(this.supabaseClient);

  Future<CustBookingModel?> sendBookingReq(String service_id , String provider_id  , String serv_title ,
      String serv_desc , String serv_price , String serv_cust_add , String serv_time , DateTime serv_date , String cust_name  , String cust_photolink , String serv_paymenthod , bool is_accepted
      )async{

    final session = supabaseClient.auth.currentSession;
    if(session != null){
      final user = supabaseClient.auth.currentUser;
      if(user != null){
        final data = await supabaseClient.from('bookings_request').insert({
          'service_id':  service_id ,
          'provider_id' : provider_id ,
          'customer_id' : user.id ,
          'serv_title' : serv_title , 'serv_desc' : serv_desc ,
          'serv_price' : serv_price ,
          'serv_cust_add' : serv_cust_add ,
          'serv_time' : serv_time ,
          'serv_date' : serv_date.toIso8601String() , 'cust_name' : cust_name ,
          'cust_photolink' : cust_photolink ,
          'serv_paymethod': serv_paymenthod ,
          'is_accepted' :is_accepted
        }).select().single();

        if(data.isEmpty){
          Get.snackbar('Error Booking', "Booking request can't send now");
          return null;
        }else{
          return CustBookingModel.fromJson(data);
        }
      }
    }

  }

}