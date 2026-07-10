import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/model/custBookingModel.dart';
import 'package:fixora/features/serviceprovider/api/ProBookingApi.dart';
import 'package:fixora/features/serviceprovider/controller/weekdatamodel.dart';
import 'package:get/get.dart';
class ProBookingController extends GetxController{
 late final ProBookingApi proBookingApi;
  RxBool isBookigReqLoaded = false.obs;
  RxList<CustBookingModel> BookingReqList = <CustBookingModel>[].obs;
  RxList<WeekDate> weekList= <WeekDate>[].obs;
  Rx<DateTime> selectedDate = DateTime.now().obs;
  RxInt isSelectedIndex =0.obs;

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

}