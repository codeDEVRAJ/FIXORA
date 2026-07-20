import 'dart:ui';

import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/api/CustNotifBookApi.dart';
import 'package:fixora/features/customer/model/CustNotificationModel.dart';
import 'package:fixora/features/customer/model/CustRejectedBookingModel.dart';
import 'package:get/get.dart';
class CustNotificationController extends GetxController{
  late final CustNotifBookApi custNotifBookApi;

  @override
  onInit(){
    custNotifBookApi = CustNotifBookApi(SupabaseService.supabaseClient);
   super.onInit();
    getAllNotification();
  }
  RxBool isCancelledStatusUpdated = false.obs;
  RxBool isNotfLoaded = false.obs;
  RxBool isStatusCheck = false.obs;
  RxList<Custnotificationmodel> notificationList = <Custnotificationmodel>[].obs;
  RxString status = "".obs;
  RxBool isRejectionInserted = false.obs;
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


  Future<String?> checkStatus(Custnotificationmodel custNotificationModel)async{
    isStatusCheck.value = true;
    try{
      final statusCheck = await custNotifBookApi.checkStatusOfBooking(custNotificationModel);
      print("fromController : --- ${statusCheck}");
      if(statusCheck!.isEmpty){
        isStatusCheck.value = false;
        return null;
      }
      status.value =  statusCheck;
      isStatusCheck.value = false;
      return status.value;
    }catch(e){
      print(e);
      isStatusCheck.value = false;
      return null;
    }
  }


  Future<void> updateCancelStatus(String? booking_acc_id)async{
    isCancelledStatusUpdated.value =true;
    try{
      await custNotifBookApi.updateStatusCancellation(booking_acc_id!);
      isCancelledStatusUpdated.value = false;
    }catch(e){
      print(e);
      throw Exception("Issue inside controller");
    }
  }

  Future<CustRejectedBookingModel?> insertRejectedBooking(CustRejectedBookingModel custRejectedModel)async{
    isRejectionInserted.value = true;
    try{
      final insert =await custNotifBookApi.CancelBooking(custRejectedModel);
      print(insert);
      if(insert == null){
        print("issue in controller");
        isRejectionInserted.value = false;
        return null;
      }
      isRejectionInserted.value = false;
      return insert;
    }
    catch(e){
      print(e);
      Get.snackbar("issue", "we are facing currently internal issue");
    }
  }

}