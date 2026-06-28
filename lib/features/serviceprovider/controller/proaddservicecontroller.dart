import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/serviceprovider/api/ProAddServiceApi.dart';
import 'package:fixora/features/serviceprovider/model/AddServiceModelpro.dart';
import 'package:get/get.dart';
class proAddserviceController extends GetxController{
  String selectedCategory = "";
  RxInt is7daysavailable = 0.obs;
  RxString selectedStartTime = "Start Time".obs;
  RxString selectedEndTime = "End Time".obs;
  RxBool isChecked  = false.obs;
  RxBool isServiceAdded = false.obs;
  late ProAddServiceApi proAddServiceApi;

  @override
  void onInit() {
    proAddServiceApi = ProAddServiceApi(SupabaseService.supabaseClient);
    super.onInit();
  }

  Future<void> Addservice(String title , String category , String desc , String price , String duration , String operating_area , bool available_days , String start_time , String end_time , String tags, String phone_no )async{
    isServiceAdded.value = true;
  final data =  await proAddServiceApi.Addservice(title,
        category,
        desc,
        price,
        duration,
        operating_area,
        available_days,
        start_time,
        end_time,
        tags,
        phone_no);
  if(data != null){
    isServiceAdded.value = false;
  }
  }
}