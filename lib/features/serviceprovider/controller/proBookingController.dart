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

  void onInit(){
    proBookingApi = ProBookingApi(SupabaseService.supabaseClient);
    super.onInit();
    LoadAllBookingReq();
    generateWeekDay();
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
      if(data != null){
        isServiceAccepted.value = true;
      }
      isServiceAccepted.value = false;
    }catch(e){
      print(e.toString());
      Get.snackbar("Not accepted", "Due to some technical issue the bookings has not been accepted");
    }
  }


  Future<void> deleteBookingReq(ProBookingaccModel deleteBookingreq)async{

  }
}