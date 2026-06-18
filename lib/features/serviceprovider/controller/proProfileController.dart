import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/serviceprovider/api/ProProfileApi.dart';
import 'package:fixora/features/serviceprovider/model/ProProfileModel.dart';
import 'package:get/get.dart';
class ProProfileController extends GetxController{
  RxBool isProProfileLoaded = false.obs;
  Rxn<ProProfileModel> ProData = Rxn<ProProfileModel>();
  late ProProfileApi proProfileApi;
  @override
  void onInit() {
    proProfileApi = ProProfileApi(SupabaseService.supabaseClient);
    super.onInit();
    getProData();
  }

  Future<ProProfileModel?> getProData() async{
    isProProfileLoaded.value = true;
    final res = await proProfileApi.getProviderData();
    if(res != null){
      ProData.value = res;
    }
    isProProfileLoaded.value = false;
  }

  Future<void> getProLogOut() async{
    await proProfileApi.getProLogOut();
  }

}