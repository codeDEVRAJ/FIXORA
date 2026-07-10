import 'package:fixora/features/customer/model/custBookingModel.dart';
import 'package:fixora/features/serviceprovider/controller/weekdatamodel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProBookingApi{
  late final SupabaseClient supabaseClient;
  ProBookingApi(this.supabaseClient);
  DateTime today = DateTime.now();
  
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


Future<List<WeekDate>> generateWeekDay() async{
    DateTime now = DateTime.now();
    int weekDay = now.weekday;

    DateTime monday = now.subtract(Duration(days: weekDay-1));
    return List.generate(7, (index){
      return WeekDate(date: monday.add(Duration(days: index)));
    });
}



}