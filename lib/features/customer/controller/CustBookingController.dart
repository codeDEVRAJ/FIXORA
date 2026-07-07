import 'package:get/get.dart';
class Custbookingcontroller extends GetxController{
  Rx<DateTime?> currentDate = Rx<DateTime?>(null);
  RxString atTime = "Time".obs;
  RxInt paymentMethodChoose = 1.obs;
}