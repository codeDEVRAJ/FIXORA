import 'package:fixora/Home.dart';
import 'package:get/get.dart';
import 'package:fixora/features/customer/auth/screen/signUpCustomer.dart';
class RouteName{
  static const String homePage = "/homePage";
  static const String signupcustomerPage = "/signupcustomerPage";


  static String getLoginPage () => homePage;
  static String getsignupcustomerPage () => signupcustomerPage;


  static List<GetPage> routes = [
    GetPage(name: homePage, page: ()=> Home()),
    GetPage(name: signupcustomerPage, page: ()=>Signupcustomer()),
  ];
}