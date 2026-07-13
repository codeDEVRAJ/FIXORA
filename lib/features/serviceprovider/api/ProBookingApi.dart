import 'package:fixora/features/customer/model/custBookingModel.dart';
import 'package:fixora/features/serviceprovider/controller/weekdatamodel.dart';
import 'package:fixora/features/serviceprovider/model/ProBookingAcceptModel.dart';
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


Future<ProBookingaccModel?> acceptBooking(ProBookingaccModel accBooking ) async{
    final session = supabaseClient.auth.currentSession;
    if(session != null){
      final user= supabaseClient.auth.currentUser;
      if(user != null){
        print("Before inserted");
        final data = await supabaseClient.from('booking_accepted').insert(
            {
              'service_id' : accBooking.service_id ,
              'provider_id' : user.id ,
              'customer_id' : accBooking.customer_id,
              'serv_title' : accBooking.serv_title,
              'serv_desc' : accBooking.serv_desc,
              'serv_price' : accBooking.serv_price ,
              'serv_cust_add' : accBooking.serv_cust_add ,
              'serv_date' : accBooking.serv_date.toIso8601String() ,
              'serv_time' : accBooking.serv_time ,
              'cust_name' : accBooking.cust_name ,
              'cust_photolink' : accBooking.cust_photolink ,
              'serv_paymethod' :accBooking.serv_paymethod ,
              'is_booking_acc'  :accBooking.is_booking_acc
            }).select().single();
        if(data.isEmpty){
          return null;
        }
        print("after inserted");
        print(data);
        return ProBookingaccModel.fromJson(data);

      }
    }
}

Future<void> removeBookingReq(CustBookingModel deleteBooking) async{
    print(deleteBooking.id!);
    if(deleteBooking.id != null) {

   await supabaseClient.from('bookings_request').delete().eq(
          'id', deleteBooking.id!);
    }
}

Future<List<ProBookingaccModel>?> getAllAcceptedBookings(bool isBookingAccepted) async{

    final user = supabaseClient.auth.currentUser;
    if(user != null) {
      final response = await supabaseClient
          .from('booking_accepted')
          .select()
          .eq('provider_id', user.id).eq('is_booking_acc',  isBookingAccepted);

      if(response.isEmpty){
        return [];
      }
      print('customer data');
      print(response);
      return response.map((e) => ProBookingaccModel.fromJson(e)).toList();
    }
}

Future<List<ProBookingaccModel>?> getAccBookingByDate(bool isBookingAccepted , DateTime searcheDate)async{
    final user = supabaseClient.auth.currentUser;
    if(user != null){
      final response = await supabaseClient.from('booking_accepted').select().eq('provider_id', user.id).eq('is_booking_acc', isBookingAccepted).eq('serv_date', searcheDate.toIso8601String().split(('T')[0]));
      if(response.isEmpty){
        return [];
      }
      print(response);
      return response.map((e) => ProBookingaccModel.fromJson(e)).toList();
    }
}

Future<List<ProBookingaccModel>?> getAccBookingToday(bool isBookinAcc  , DateTime today) async{
    final user = supabaseClient.auth.currentUser;
    if(user!= null){
      final response = await supabaseClient.from('accepted_booking').select().eq('provider_id', user.id ).eq('serv_date', today);
      if(response.isEmpty){
        return [];
      }
      print(response);
      return response.map((e) => ProBookingaccModel.fromJson(e)).toList();
    }
}

}