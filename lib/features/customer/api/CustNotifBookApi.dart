import 'package:fixora/features/customer/model/CustNotificationModel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
class CustNotifBookApi{
  late final SupabaseClient supabaseClient;
  CustNotifBookApi(this.supabaseClient);

  Future<List<Custnotificationmodel>?> getAllNotification() async{
    final session = supabaseClient.auth.currentSession;
    if(session != null){
      final user = supabaseClient.auth.currentUser;
      if(user != null){
        print(user.id);
        final response = await supabaseClient.from('booking_accepted').select(
          '''
          * , 
          Customer(*) , 
          Provider(*), 
          services(*)
          '''
        ).eq('customer_id', user.id).order('created_at'   ,ascending: false);
        print(response);
        return response.map((e) => Custnotificationmodel.fromJson(e)).toList();
      }
    }
  }

}