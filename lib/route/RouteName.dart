import 'package:fixora/config/AuthCheck/AuthCheck.dart';
import 'package:fixora/features/customer/screens/custHome.dart';
import 'package:get/get.dart';
import 'package:fixora/features/customer/auth/screen/signUpCustomer.dart';
import 'package:fixora/features/customer/auth/screen/loginpagecust.dart';
class RouteName{
  static const String signupcustomerPage = "/signupcustomerPage";
  static const String logincustPage ="/logincustPage";
  static const String custhomePage = "/custhomePage";
  static const String authcheckPage = "/authcheckPage";


  static String getsignupcustomerPage () => signupcustomerPage;
  static String getlogincustPage ()=> logincustPage;
  static String getcusthomePage ()=> custhomePage;
  static String getauthcheckPage() => authcheckPage;

  static List<GetPage> routes = [
    GetPage(name: signupcustomerPage, page: ()=>Signupcustomer() , transition: Transition.rightToLeft),
    GetPage(name: logincustPage, page: ()=> Loginpagecust()  , transition: Transition.rightToLeft),
    GetPage(name: custhomePage, page: ()=> Custhome()  , transition: Transition.leftToRight),
    GetPage(name: authcheckPage, page: ()=> Authcheck() )

  ];
}