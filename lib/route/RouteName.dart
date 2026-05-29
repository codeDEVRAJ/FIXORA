import 'package:get/get.dart';
import 'package:fixora/features/customer/auth/screen/signUpCustomer.dart';
import 'package:fixora/features/customer/auth/screen/loginpagecust.dart';
class RouteName{
  static const String signupcustomerPage = "/signupcustomerPage";
  static const String logincustPage ="/logincustPage";


  static String getsignupcustomerPage () => signupcustomerPage;
  static String getlogincustPage ()=> logincustPage;


  static List<GetPage> routes = [
    GetPage(name: signupcustomerPage, page: ()=>Signupcustomer() , transition: Transition.rightToLeft),
    GetPage(name: logincustPage, page: ()=> Loginpagecust()  , transition: Transition.rightToLeft),

  ];
}