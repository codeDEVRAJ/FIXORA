import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/serviceprovider/api/ProHomeApi.dart';
import 'package:get/get.dart';
class ProHomeController extends GetxController{
  RxInt currentIndex = 0.obs;
  RxBool isOnline = false.obs;
  RxBool isPriceLoaded = false.obs;
  RxInt total = 0.obs;
  late final ProHomeApi proHomeApi;
  RxBool isMonthLydataLoaded = false.obs;
  RxInt totalMonth = 0.obs;
  RxInt totalJobs= 0.obs;

  @override
  void onInit() {
    proHomeApi = ProHomeApi(SupabaseService.supabaseClient);
    super.onInit();
    getTotalTodaysMoney();
    getTotalMonthData();
  }

  Future<void> getTotalTodaysMoney() async{
    try{
      isPriceLoaded.value = true;
   final price = await proHomeApi.getTodayMoney();

   if(price != null){

     total.value = price;
     print(total);
     isPriceLoaded.value = false;

   }
    }catch(e){
      print(e);
      isPriceLoaded.value = false;

    }

  }

  Future<void> getTotalMonthData() async{
    isMonthLydataLoaded.value = true;

    try{
      final (res , jobs) = await proHomeApi.getTotalMonthlyData();
      totalMonth.value = res;
      totalJobs.value = jobs;

      print(totalMonth);
      print(totalJobs);
      isMonthLydataLoaded.value = false;
    }catch(e){
      print(e);
      Get.snackbar("Issue", "we are facing issue currently you can open app again ");
      isMonthLydataLoaded.value = false;
    }
  }
}