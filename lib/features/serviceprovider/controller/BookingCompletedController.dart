import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/serviceprovider/api/bookingCompletApi.dart';
import 'package:fixora/features/serviceprovider/model/BookingCompleteModel.dart';
import 'package:get/get.dart';
class BookingCompletedController extends GetxController{
 late final BookingCompleteApi bookingCompleteApi;
 RxBool isBookingCompleted = false.obs;
  @override
  void onInit() {
    bookingCompleteApi = BookingCompleteApi(SupabaseService.supabaseClient);
    super.onInit();
  }

  Future<BookingCompleteModel?> workCompleted(BookingCompleteModel bookingCompletedModel) async{
    isBookingCompleted.value = true;
    try{

      final data = await bookingCompleteApi.workCompleted(bookingCompletedModel);
      if(data != null){
        isBookingCompleted.value = false;
        return data;
      }
    }catch(e){
      print(e);
      Get.snackbar("Error", "Due to some technical glitch the booking is not comleted");
    }

  }
}