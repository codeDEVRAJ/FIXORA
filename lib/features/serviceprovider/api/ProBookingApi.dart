import 'package:fixora/features/customer/model/custBookingModel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProBookingApi{
  late final SupabaseClient supabaseClient;
  ProBookingApi(this.supabaseClient);

  Future<List<CustBookingModel>?> GetBookingsReq() async{
    final session =  supabaseClient.auth.currentSession;
    if(session != null){
      final user =  supabaseClient.auth.currentUser;
      if(user != null){
        final data = await supabaseClient.from('bookings_request').select().eq('provider_id', user.id);
        if(data.isEmpty){
          return [];
        }
        return data.map((e) => CustBookingModel.fromJson(e)).toList();
      }
    }
  }

}