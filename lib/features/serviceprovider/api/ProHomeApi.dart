import 'package:fixora/features/serviceprovider/model/BookingCompleteModel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProHomeApi{
  late final SupabaseClient supabaseClient;
  ProHomeApi(this.supabaseClient);

  Future<int> getTodayMoney() async {
    final user = supabaseClient.auth.currentUser;

    if (user == null) return 0;

    try {
      final now = DateTime.now();
      final today = DateTime(now.year , now.month , now.day);
      final endDay = today.add(const Duration(days: 1));
      final response = await supabaseClient
          .from('booking_completed')
          .select('price')
          .eq('provider_id', user.id)
          .eq('complete', true)
          .gte('date', today.toIso8601String()).lt('date', endDay.toIso8601String());

      print(response);

      int total = 0;

      for (final row in response) {

        total += (row['price'] as num).toInt();

        print(total);
        print(row['price']);
      }

      return total;
    } catch (e) {
      print(e);
      return 0;
    }
  }
  Future<(int , int)> getTotalMonthlyData() async{
    final user = supabaseClient.auth.currentUser;


    if(user == null)return (0 , 0);
    try {
      final now = DateTime.now();

      final startMonth = DateTime(now.year, now.month, 1);

      final endMonth = DateTime(now.year, now.month + 1, 1);
      int total = 0;
      int jobsDOne = 0;
      final response = await supabaseClient.from('booking_completed').select(
          'price').eq('complete', true).eq('provider_id', user.id).gte(
          'date', startMonth.toIso8601String()).lt('date', endMonth.toIso8601String());

      for(final res in response){
        total += (res['price'] as num).toInt();
      }
      jobsDOne = response.length;
     print(total);
      return (total ,jobsDOne) ;
    }catch(e){
      print(e);
      return (0 , 0);
    }
  }
}


