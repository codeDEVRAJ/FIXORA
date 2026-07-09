import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/model/custBookingModel.dart';
import 'package:fixora/features/serviceprovider/api/ProBookingApi.dart';
import 'package:get/get.dart';
class ProBookingController extends GetxController{
 late final ProBookingApi proBookingApi;
  RxBool isBookigReqLoaded = false.obs;
  RxList<CustBookingModel> BookingReqList = <CustBookingModel>[].obs;

  void onInit(){
    proBookingApi = ProBookingApi(SupabaseService.supabaseClient);
    super.onInit();
    LoadAllBookingReq();
  }

  Future<void> LoadAllBookingReq() async{
    isBookigReqLoaded.value = true;
    final data = await proBookingApi.GetBookingsReq();
    if(data != null){
      BookingReqList.value = data ;
    }
    isBookigReqLoaded.value=false;
  }
}