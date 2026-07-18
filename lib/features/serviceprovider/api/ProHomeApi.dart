import 'package:fixora/features/serviceprovider/model/BookingCompleteModel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProHomeApi{
  late final SupabaseClient supabaseClient;
  ProHomeApi(this.supabaseClient);


  Future<int?> getTodayMoney() async{
    try {
      final user = supabaseClient.auth.currentUser;
      if (user != null) {
        final response = await supabaseClient.from('booking_completed').select('price').eq('provider_id', user.id).eq('complete', true).eq('date', DateTime.now().toIso8601String().split('T')[0]);
        int total=0;
        for (final res in response){
          total +=( res['price'] as num).toInt();
        }
        print(total);
        return total;
      }
    }catch(e){
      print(e);
      return 0;
    }
  }
}