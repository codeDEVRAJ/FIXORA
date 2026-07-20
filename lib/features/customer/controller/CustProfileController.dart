import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/api/CustProfileApi.dart';
import 'package:fixora/features/customer/model/CustProfileModel.dart';
import 'package:get/get.dart';
class CustProfileController extends GetxController{
  RxBool isProfilLoaded = false.obs;
  late final CustProfileApi custProfileApi;
  Rxn<CustProfileModel> CustData = Rxn<CustProfileModel>();
  RxBool isTotalBookingLoaded = false.obs;
  RxInt totalBooking = 0.obs;
  @override
  void onInit()  {
    custProfileApi =  CustProfileApi(SupabaseService.supabaseClient);
    super.onInit();
    loadCustDate();
    getTotalBooking();
  }

  void loadCustDate() async{
    isProfilLoaded.value = true;
    final data = await custProfileApi.getUserData();
    if(data != null){
      CustData.value = data;
    }
    isProfilLoaded.value = false;
  }

  void GetCustLogOut() async{
    await custProfileApi.CustLogOut();
  }

  Future<int> getTotalBooking()async{
    isTotalBookingLoaded.value = true;
    try{
      final res = await custProfileApi.getTotalBooking();
      if(res != null){
        totalBooking.value = res;
        isTotalBookingLoaded.value = false;
      }
      return totalBooking.value;
    }catch(e){
      print(e);
      isTotalBookingLoaded.value = false;
      return 0;
    }
  }

}