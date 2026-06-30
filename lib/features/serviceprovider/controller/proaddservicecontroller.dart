import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/serviceprovider/api/ProAddServiceApi.dart';
import 'package:fixora/features/serviceprovider/model/AddServiceModelpro.dart';
import 'package:get/get.dart';
class proAddserviceController extends GetxController{
  RxBool isServiceLoaded = false.obs;
  String selectedCategory = "";
  RxInt is7daysavailable = 1.obs;
  List<Addservicemodelpro> services = [];
  RxString selectedStartTime = "10:00 AM".obs;
  RxString selectedEndTime = "7:00 PM".obs;
  RxBool isChecked  = false.obs;
  RxBool isServiceAdded = false.obs;
  late ProAddServiceApi proAddServiceApi;

  @override
  void onInit() {
    proAddServiceApi = ProAddServiceApi(SupabaseService.supabaseClient);
    super.onInit();
    getServicesData();
  }

  Future<void> Addservice(String title , String category , String desc , String price , String duration , String operating_area , int available_days , String start_time , String end_time , String tags, String phone_no )async{

    isServiceAdded.value = false;
    try {
      final data = await proAddServiceApi.Addservice(
          title,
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

      if (data != null) {
        isServiceAdded.value = true;
      }
    }catch(e){

    isServiceAdded.value = false;
    rethrow;
    }
  }
Future<void> getServicesData()async{
    isServiceLoaded.value = true;
    services= (await proAddServiceApi.getServicesData())!;
    update();
    isServiceLoaded.value = false;

}

}