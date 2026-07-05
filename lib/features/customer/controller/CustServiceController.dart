import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/api/CustServiceApi.dart';
import 'package:fixora/features/customer/model/custservicemodel.dart';
import 'package:get/get.dart';
class Custservicecontroller extends GetxController{
  late final CustServiceApi custServiceApi;
  RxInt searchBy = 0.obs;
  RxList<CustServiceModel> currentList  = <CustServiceModel>[].obs;
  RxList<CustServiceModel> servicesList = <CustServiceModel>[].obs;
  RxList<CustServiceModel> searchresultList = <CustServiceModel>[].obs;
  RxList<CustServiceModel> categorysearchList =<CustServiceModel>[].obs;
  RxBool isServicesLoaded = false.obs;

  @override
  void onInit() {
    custServiceApi =  CustServiceApi(SupabaseService.supabaseClient);
    super.onInit();
    getServicesData();
  }

  Future<RxList<CustServiceModel>?> getServicesData() async{
    isServicesLoaded.value = true;
    searchBy.value = 1;
    final data = await custServiceApi.getServicesData();
    if(data != null){
      servicesList.value = data;
      isServicesLoaded.value = false;
    }
    return servicesList;

  }

  Future<RxList<CustServiceModel>?> getServiceDataByCategory(String Category) async{
    isServicesLoaded.value = true;
    searchBy.value = 2;
    final data = await custServiceApi.getListByCategory(Category);
    if(data != null){
      categorysearchList.value = data;
      isServicesLoaded.value = false;
    }
    return categorysearchList;
  }


  Future<RxList<CustServiceModel>?> getServiceDataBySearch(String query) async{
    isServicesLoaded.value = true;
    searchBy.value = 3;
    final data = await custServiceApi.getListBySearch(query);
    if(data != null){
      searchresultList.value =data;
      isServicesLoaded.value = false;
    }
    return searchresultList;
  }
}