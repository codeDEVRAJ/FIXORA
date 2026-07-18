import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/serviceprovider/api/ProHomeApi.dart';
import 'package:get/get.dart';
class ProHomeController extends GetxController{
  RxInt currentIndex = 0.obs;
  RxBool isOnline = false.obs;
  RxBool isPriceLoaded = false.obs;
  RxInt total = 0.obs;
  late final ProHomeApi proHomeApi;


  @override
  void onInit() {
    proHomeApi = ProHomeApi(SupabaseService.supabaseClient);
    super.onInit();
  }

  Future<void> getTotalTodaysMoney() async{
    try{
      isPriceLoaded.value = true;
     total.value = (await proHomeApi.getTodayMoney())!;
     isPriceLoaded.value = false;
    }catch(e){
      print(e);
    }

  }
}