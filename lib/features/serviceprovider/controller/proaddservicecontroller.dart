import 'package:get/get.dart';
class proAddserviceController extends GetxController{
  String selectedCategory = "";
  RxInt is7daysavailable = 0.obs;
  RxString selectedStartTime = "Start Time".obs;
  RxString selectedEndTime = "End Time".obs;
  RxBool isChecked  = false.obs;
}