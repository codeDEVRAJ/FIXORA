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
              'serv_date' : accBooking.serv_date.toIso8601String().split('T')[0],
              'serv_time' : accBooking.serv_time,
              'serv_paymethod': accBooking.serv_paymethod,
              'is_booking_acc'  :accBooking.is_booking_acc,
              'booking_requested_at':
              accBooking.booking_requested_at?.toIso8601String(),

              'booking_accepted_at':
              accBooking.booking_accepted_at?.toIso8601String(),

              'work_started_at':
              accBooking.work_started_at?.toIso8601String(),

              'work_completed_at':
              accBooking.work_completed_at?.toIso8601String(),
              'status' :accBooking.status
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

Future<List<ProBookingaccModel>?> getAllAcceptedBookings() async{

    final user = supabaseClient.auth.currentUser;
    if(user != null) {
      final response = await supabaseClient
          .from('booking_accepted')
          .select('''
                  *,
        services(*) , 
        Provider(*),
        Customer(*) 
          ''')
          .eq('provider_id', user.id).eq('is_booking_acc',  true).neq('status', "Work Completed").neq('status', 'Booking Cancelled By Customer');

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
      final response = await supabaseClient.from('booking_accepted').select('''
           *,
        services(*) , 
        Provider(*),
        Customer(*)
      ''').eq('provider_id', user.id).eq('is_booking_acc', isBookingAccepted).eq('serv_date', searcheDate.toIso8601String().split(('T')[0])).neq('status', "Work Completed").neq('status', "Booking Cancelled By Customer");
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
      final response = await supabaseClient.from('booking_accepted').select(
        '''
        *,
        services(*) , 
        Provider(*),
        Customer(*) 
        '''
      ).eq('provider_id', user.id ).eq('serv_date', today.toIso8601String().split('T')[0]).eq('is_booking_acc', isBookinAcc).neq('status', "Work Completed").neq('status', 'Booking Cancelled By Customer');
      if(response.isEmpty){
        return [];
      }
      print(response);
      return response.map((e) => ProBookingaccModel.fromJson(e)).toList();
    }
}

  Future<void> updateWorkStatus(String bookingId) async {

    final user = supabaseClient.auth.currentUser;

    if(user == null) return;

    final response = await supabaseClient
        .from('booking_accepted')
        .update({
      'status': 'Work Started',
      'work_started_at': DateTime.now().toIso8601String(),
    })
        .eq('provider_id', user.id)
        .eq('id', bookingId)
        .select();

    print(response);
    
  }
  
  Future<void> CompleteWork(String booking_id ) async{
    try{
    final user = supabaseClient.auth.currentUser;

      if(user != null){
        final data = await supabaseClient
            .from("booking_accepted")
            .update({
          'status': "Work Completed",
          'work_completed_at': DateTime.now().toIso8601String(),
        }).eq('id', booking_id)
            .eq('provider_id', user.id)
            .eq('status', "Work Started")
            .select();
        if (data.isEmpty) {
          print("Booking already completed or invalid state.");
          return;
        }

        print("Booking marked as completed.");
        print(data);
      }
    }catch(e){
      print(e);
    }
  }
}