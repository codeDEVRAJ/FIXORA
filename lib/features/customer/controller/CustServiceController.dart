import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/api/CustServiceApi.dart';
import 'package:fixora/features/customer/model/custservicemodel.dart';
import 'package:get/get.dart';
class Custservicecontroller extends GetxController{
  late final CustServiceApi custServiceApi;
  RxInt searchBy = 1.obs;
  RxString appBarTitle = "All Services".obs;
  RxString appBarSubTitle = "Full Directory".obs;
  RxList<CustServiceModel> servicesList = <CustServiceModel>[].obs;
  RxList<CustServiceModel> searchresultList = <CustServiceModel>[].obs;
  RxList<CustServiceModel> categorysearchList =<CustServiceModel>[].obs;
  RxBool isServicesLoaded = false.obs;

  @override
  void onInit() {
    custServiceApi =  CustServiceApi(SupabaseService.supabaseClient);
    super.onInit();
    loadAllServiceData();
  }


  Future<RxList<CustServiceModel>?> loadAllServiceData() async{
    isServicesLoaded.value = true;
    searchBy.value = 1;
     appBarTitle.value = "All Services";
     appBarSubTitle.value= "Full Directory";
    final data = await custServiceApi.getServicesData();
    if(data != null){
      servicesList.value = data;
      isServicesLoaded.value = false;
    }
    return servicesList;

  }

  Future<RxList<CustServiceModel>?> loadServiceDataByCategory(String Category) async{
    isServicesLoaded.value = true;
    searchBy.value = 2;
    appBarTitle.value =Category;
    appBarSubTitle.value= "Category";
    final data = await custServiceApi.getListByCategory(Category);
    if(data != null){
      servicesList.value = data;
      isServicesLoaded.value = false;
    }
    return categorysearchList;
  }


  Future<RxList<CustServiceModel>?> loadServiceDataBySearch(String query) async{
    isServicesLoaded.value = true;
    searchBy.value = 3;
    appBarTitle.value = query;
    appBarSubTitle.value= "Search Results";
    final data = await custServiceApi.getListBySearch(query);
    if(data != null){
      servicesList.value =data;
      isServicesLoaded.value = false;
    }
    return searchresultList;
  }
}