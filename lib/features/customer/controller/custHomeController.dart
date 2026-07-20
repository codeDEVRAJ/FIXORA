import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/api/CustHomeApi.dart';
import 'package:fixora/features/customer/model/CustHomeModel.dart';
import 'package:get/get.dart';
class CustHomeController extends GetxController{
  RxInt myIndex = 0.obs;
  late final CustHomeApi custHomeApi;


  @override
  void onInit() {
    custHomeApi = CustHomeApi(SupabaseService.supabaseClient);
    super.onInit();
  }

}