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


  RxBool isSearchedByDataLoad = false.obs;
  RxList<ProBookingaccModel> searchedByDateList =<ProBookingaccModel>[].obs;


  RxBool isBookingStatusUpdated= false.obs;
  RxBool isBookingCompletedStatus = false.obs;
  @override

  void onInit(){
    proBookingApi = ProBookingApi(SupabaseService.supabaseClient);
    super.onInit();
    LoadAllBookingReq();
    generateWeekDay();
    getAccBokingByDate(true, selectedDate.value);
    getAllaccBookingreq(true);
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
      await proBookingApi.removeBookingReq(deleteBookingreq);
      BookingReqList.removeWhere((e) =>e.id == deleteBookingreq.id);
      isServiceDeletedFromreqtble.value = false;
    }catch(e){
      print(e.toString());
      Get.snackbar("Error", "Due to some technical issue we cant perform that action at this time");
    }

  }


  Future<void> getAllaccBookingreq(bool isBookingAccepted) async{
    isaccBokingLoaded.value = true;
    try{
      final response = await proBookingApi.getAllAcceptedBookings(isBookingAccepted);
      if(response != null){
        AccBookingList.value = response;
      }
      isaccBokingLoaded.value = false;
    }catch(e){
      print(e);
      Get.snackbar('Issue', e.toString());
    }
  }


  Future<void> getAccBokingByDate(bool isBookingAccepted , DateTime searchedDate) async{
    isSearchedByDataLoad.value = true;
    try{
      final response = await proBookingApi.getAccBookingByDate(isBookingAccepted, searchedDate);
      if(response != null){
        searchedByDateList.value = response;
      }
      isSearchedByDataLoad.value = false;
    }catch(e){
      print(e);
      Get.snackbar('Issue', "Due to some technical issue we cant assist for your request");
    }
  }

Future<void> UpdateStatus(String booking_id) async{
    isBookingStatusUpdated.value = true;
    try{
      await proBookingApi.updateWorkStatus(booking_id);

      print("Controller Success");

      isBookingStatusUpdated.value = false;

      await getAllaccBookingreq(true);
      await getAccBokingByDate(true, selectedDate.value);
    }catch(e){
      print(e);
      isBookingStatusUpdated.value = false;

    }

}

Future<void> WorkCompleted(String booking_id ) async{
  isBookingCompletedStatus.value = true;
    try{
      await proBookingApi.CompleteWork(booking_id );
      print("success");
      isBookingCompletedStatus.value = false;

      await getAllaccBookingreq(true);
      await getAccBokingByDate(true, selectedDate.value);
    }catch(e){
      print(e);
      isBookingCompletedStatus.value = false;

    }
}

}