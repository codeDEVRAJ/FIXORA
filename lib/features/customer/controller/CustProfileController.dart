import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/api/CustProfileApi.dart';
import 'package:fixora/features/customer/model/CustProfileModel.dart';
import 'package:get/get.dart';
class CustProfileController extends GetxController{
  RxBool isProfilLoaded = false.obs;
  late final CustProfileApi custProfileApi;
  Rxn<CustProfileModel> CustData = Rxn<CustProfileModel>();
  @override
  void onInit()  {
    custProfileApi =  CustProfileApi(SupabaseService.supabaseClient);
    super.onInit();
    loadCustDate();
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

}