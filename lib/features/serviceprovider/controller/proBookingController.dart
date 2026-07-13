import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/model/custBookingModel.dart';
import 'package:fixora/features/serviceprovider/api/ProBookingApi.dart';
import 'package:fixora/features/serviceprovider/controller/weekdatamodel.dart';
import 'package:fixora/features/serviceprovider/model/ProBookingAcceptModel.dart';
import 'package:get/get.dart';
class ProBookingController extends GetxController{
 late final ProBookingApi proBookingApi;
  RxBool isBookigReqLoaded = false.obs;
  RxList<CustBookingModel> BookingReqList = <CustBookingModel>[].obs;
  RxList<WeekDate> weekList= <WeekDate>[].obs;
  Rx<DateTime> selectedDate = DateTime.now().obs;
  RxInt isSelectedIndex =0.obs;

  RxBool isServiceAccepted = false.obs;
  RxBool isServiceDeletedFromreqtble = false.obs;

  RxBool isaccBokingLoaded = false.obs;
  RxList<ProBookingaccModel> AccBookingList =<ProBookingaccModel>[].obs;

  void onInit(){
    proBookingApi = ProBookingApi(SupabaseService.supabaseClient);
    super.onInit();
    LoadAllBookingReq();
    generateWeekDay();
    getAllaccBookingreq();
  }

  Future<void> LoadAllBookingReq() async{
    isBookigReqLoaded.value = true;
    final data = await proBookingApi.GetBookingsReq();
    if(data != null){
      BookingReqList.value = data ;
    }
    isBookigReqLoaded.value=false;
  }





  Future<void> generateWeekDay()async{
    final weeklist = await proBookingApi.generateWeekDay();
    if(weeklist.isNotEmpty){
      weekList.value = weeklist;
      isSelectedIndex.value = weeklist.indexWhere(
              (day)=> day.date.day == DateTime.now().day &&
                      day.date.month == DateTime.now().month &&
                     day.date.year == DateTime.now().year
      );
    }
    return null;
  }


  Future<ProBookingaccModel?> acceptBookingreq(ProBookingaccModel bookingreq) async{
    isServiceAccepted.value = true;
    try{
      final data = await proBookingApi.acceptBooking(bookingreq);
      isServiceAccepted.value = false;
      return data;
    }catch(e){
      isServiceAccepted.value = false;
      print(e);

      Get.snackbar(
        "Not accepted",
        "Due to some technical issue the booking has not been accepted",
      );

      return null;
    }
  }


  Future<void> deleteBookingReq(CustBookingModel deleteBookingreq)async{
    isServiceDeletedFromreqtble.value = true;
    try{
      await Future.delayed(Duration(seconds: 2));
      await proBookingApi.removeBookingReq(deleteBookingreq);
      isServiceDeletedFromreqtble.value = false;
    }catch(e){
      print(e.toString());
      Get.snackbar("Error", "Due to some technical issue we cant perform that action at this time");
    }

  }


  Future<void> getAllaccBookingreq() async{
    isaccBokingLoaded.value = true;
    try{
      final response = await proBookingApi.getAllAcceptedBookings();
      if(response != null){
        AccBookingList.value = response;
      }
      isaccBokingLoaded.value = false;
    }catch(e){
      print(e);
      Get.snackbar('Issue', e.toString());
    }
  }
}