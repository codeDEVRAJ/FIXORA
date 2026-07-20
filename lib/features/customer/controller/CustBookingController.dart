import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/api/CustBookingApi.dart';

import 'package:get/get.dart';
class Custbookingcontroller extends GetxController{
  late final CustBookingApi custBookingApi;
  Rx<DateTime?> currentDate = Rx<DateTime?>(null);
  RxString atTime = "".obs;
  RxInt paymentMethodChoose = 1.obs;
  RxBool isRequestSend = false.obs;


  RxBool isStatusofbookingChecked = false.obs;
  RxString status = "".obs;


  @override
  void onInit() {
    custBookingApi = CustBookingApi(SupabaseService.supabaseClient);
    super.onInit();
  }

  Future<void> sendBookingRequest( String service_id , String provider_id ,String serv_title, String serv_desc,String serv_price , String serv_cust_add ,
      String serv_time , DateTime serv_date , String cust_name , String cust_photolink , String serv_paymethod , bool is_accepted
      )async{
    isRequestSend.value = false;
    try {
      final data = await custBookingApi.sendBookingReq(
          service_id,
          provider_id,
          serv_title,
          serv_desc,
          serv_price,
          serv_cust_add,
          serv_time,
          serv_date,
          cust_name,
          cust_photolink,
          serv_paymethod ,
          is_accepted
      );
      if(data != null){
        isRequestSend.value = true;
      }
    }catch(e){
      isRequestSend.value = false;
      rethrow;
    }

  }

}