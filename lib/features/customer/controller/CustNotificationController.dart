import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/api/CustNotifBookApi.dart';
import 'package:fixora/features/customer/model/CustNotificationModel.dart';
import 'package:get/get.dart';
class CustNotificationController extends GetxController{
  late final CustNotifBookApi custNotifBookApi;
  @override
  onInit(){
    custNotifBookApi = CustNotifBookApi(SupabaseService.supabaseClient);
   super.onInit();
    getAllNotification();
  }
  RxBool isNotfLoaded = false.obs;
  RxList<Custnotificationmodel> notificationList = <Custnotificationmodel>[].obs;
  Future<void> getAllNotification() async{
    isNotfLoaded.value = true;
    try{
      final response = await custNotifBookApi.getAllNotification();
      print(response);
      if(response != null){
        notificationList.value = response;
      }
      isNotfLoaded.value = false;

    }catch(e){
      print(e);
      Get.snackbar('Error', "Due to some internal issue we cant show notification at this time");
    }
  }

}