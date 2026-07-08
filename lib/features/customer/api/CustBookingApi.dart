import 'package:fixora/features/customer/model/custBookingModel.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CustBookingApi{
  late SupabaseClient supabaseClient;

  CustBookingApi(this.supabaseClient);


  Future<List<CustBookingModel>?> sendBookingReq(String provider_id , String )
}