import 'package:fixora/features/serviceprovider/model/BookingCompleteModel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get/get.dart';
class BookingCompleteApi{
  late final SupabaseClient supabaseClient;

  BookingCompleteApi(this.supabaseClient);


  Future<BookingCompleteModel?> workCompleted(
      BookingCompleteModel bookingCompleteModel) async {

    final session = supabaseClient.auth.currentSession;

    if (session == null) return null;

    final user = supabaseClient.auth.currentUser;

    if (user == null) return null;

    try {
      final data = await supabaseClient
          .from('booking_completed')
          .insert({
        'booking_acc_id': bookingCompleteModel.booking_acc_id,
        'customer_id': bookingCompleteModel.customer_id,
        'provider_id': bookingCompleteModel.provider_id,
        'service_id': bookingCompleteModel.service_id,
        'complete': bookingCompleteModel.complete,
        'price': bookingCompleteModel.price,
        'date': bookingCompleteModel.date.toIso8601String(),
      })
          .select()
          .single();

      return BookingCompleteModel.fromJson(data);

    } catch (e) {
      print(e);
      Get.snackbar("Issue", "Internal Issue");
      return null;
    }
  }
  
  //
  // Future<List<BookingCompleteModel>?> getCompletedBookings(BookingCompleteModel bookingCompleteModel) async{
  //   final user = supabaseClient.auth.currentUser;
  //   if(user != null){
  //     final response = await supabaseClient.from('booking_completed').select(
  //       '''
  //       * ,
  //       booking_accepted(*) ,
  //       Customer(*),
  //       Provider(*),
  //       services(*)
  //       '''
  //     ).eq("id", bookingCompleteModel.id!).eq('complete', true);
  //   }
  // }

}