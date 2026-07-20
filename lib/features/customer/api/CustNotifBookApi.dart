import 'package:fixora/features/customer/model/CustNotificationModel.dart';
import 'package:fixora/features/customer/model/CustRejectedBookingModel.dart';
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



  Future<String?> checkStatusOfBooking(Custnotificationmodel custNotificationModel)async{
    final user = supabaseClient.auth.currentUser;
    if(user == null) return "";
    try{
      final check = await supabaseClient
          .from('booking_accepted')
          .select('status')
          .eq('id', custNotificationModel.booking_acc_id)
          .maybeSingle();

      print("Check Check : ---- ${check}");
      if(check == null){
        return null;
      }

      return check['status'];

    }catch(e){
      print(e);
      throw Exception("Issue with query");
    }
  }


  Future<void> updateStatusCancellation(String? booking_acc_id) async{
    final user  = supabaseClient.auth.currentUser;
    if(user == null) return null;
    try{
      final updated = await supabaseClient
          .from('booking_accepted')
          .update({
        'status': 'Booking Cancelled By Customer',
        'cancelled' : true,
        'cancel_at': DateTime.now().toIso8601String(),
      }).eq('customer_id', user.id)
          .eq('is_booking_acc', true)
          .eq('status', 'Booking Accepted')
          .eq('id', booking_acc_id!)
          .select().maybeSingle();
print(updated);
    }catch(e){
      print(e);
      throw Exception(e.toString());
    }

  }


  Future<CustRejectedBookingModel?> CancelBooking(CustRejectedBookingModel custRejectedModel)async{
    final user = supabaseClient.auth.currentUser;

    if(user != null){


      final insertIntoCancelledBooking = await supabaseClient.from('booking_rejected').insert({
        'booking_acc_id' : custRejectedModel.booking_acc_id ,
        'service_id' : custRejectedModel.service_id ,
        'provider_id' : custRejectedModel.provider_id ,
        'customer_id' : custRejectedModel.customer_id ,
        'cancelled' : custRejectedModel.cancelled ,
        'price' : custRejectedModel.price ,
        'dateTime' : custRejectedModel.dateTime.toIso8601String()
      }).select().single();

      return CustRejectedBookingModel.fromJson(insertIntoCancelledBooking);
    }
    return null;

  }
}