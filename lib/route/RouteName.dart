import 'package:fixora/config/AuthCheck/AuthCheck.dart';
import 'package:fixora/features/customer/auth/screen/verifyemailcustpage.dart';
import 'package:fixora/features/customer/screens/CustProviderList.dart';
import 'package:fixora/features/customer/screens/custBookingPage.dart';
import 'package:fixora/features/customer/screens/custBottomNavigationBar.dart';
import 'package:fixora/features/customer/screens/custHome.dart';
import 'package:fixora/features/customer/screens/custViewBookingPage.dart';
import 'package:fixora/features/serviceprovider/auth/screen/loginPro.dart';
import 'package:fixora/features/serviceprovider/auth/screen/signupProv.dart';
import 'package:fixora/features/serviceprovider/auth/screen/verifyemailpropage.dart';
import 'package:fixora/features/serviceprovider/screen/AddservicePro.dart';
import 'package:fixora/features/serviceprovider/screen/probottomnavigation.dart';
import 'package:get/get.dart';
import 'package:fixora/features/customer/auth/screen/signUpCustomer.dart';
import 'package:fixora/features/customer/auth/screen/loginpagecust.dart';
import 'package:fixora/features/serviceprovider/screen/HomePro.dart';
class RouteName{
  static const String signupcustomerPage = "/signupcustomerPage";
  static const String logincustPage ="/logincustPage";
  static const String custhomePage = "/custhomePage";
  static const String authcheckPage = "/authcheckPage";
  static const String signupProPage = "/signupproPage";
  static const String loginproPage = "/loginproPage";
  static const String homeproPage = "/homeproPage";
  static const String custbottomnavPage= "/custbottomnavPage";
  static const String probottomnavPage="/probottomnavPage";
  static const String verifyemailcustPage = "/verifyemailcustPage";
  static const String custproviderlistPage = "/custproviderlistPage";
  static const String verifyemailproPage ="/verifyemailproPage";
  static const String addserviceproPage = "/addserviceproPage";
  static const String custBookingPage = "/custBookingPage";
  static const String custViewBookingPage= "/custViewBookingPage";


  static String getsignupcustomerPage () => signupcustomerPage;
  static String getlogincustPage ()=> logincustPage;
  static String getcusthomePage ()=> custhomePage;
  static String getauthcheckPage() => authcheckPage;
  static String getsignupproPage ()=> signupProPage;
  static String getloginproPage ()=> loginproPage;
  static String gethomeproPage ()=> homeproPage;
  static String getcustbottomnavPage ()=> custbottomnavPage;
  static String getprobottomnavPage()=> probottomnavPage;
  static String getverifyemailcustPage()=> verifyemailcustPage;
  static String getcustproviderlistPage ()=> custproviderlistPage;
  static String getverifyemailproPage ()=> verifyemailproPage;
  static String getaddserviceproPage() => addserviceproPage;
  static String getcustbookingpage() => custBookingPage;
  static String getcustviewbookingpage()=> custViewBookingPage;

  static List<GetPage> routes = [
    GetPage(name: signupcustomerPage, page: ()=>Signupcustomer() , transition: Transition.rightToLeft),
    GetPage(name: logincustPage, page: ()=> Loginpagecust()  , transition: Transition.rightToLeft),
    GetPage(name: custhomePage, page: ()=> Custhome()  , transition: Transition.leftToRight),
    GetPage(name: authcheckPage, page: ()=> Authcheck()) ,
    GetPage(name: signupProPage , page: ()=> Signupprov(), transition: Transition.rightToLeft),
    GetPage(name: loginproPage, page: ()=> Loginprov() , transition: Transition.rightToLeft),
    GetPage(name: homeproPage, page: ()=> Homepro() , transition: Transition.leftToRight),
    GetPage(name: custbottomnavPage, page:()=> Custbottomnavigationbar()),
    GetPage(name: probottomnavPage, page: ()=> Probottomnavigation()),
    GetPage(name: verifyemailcustPage, page: ()=> Verifyemailcustpage(),transition: Transition.leftToRight),
    GetPage(name: custproviderlistPage, page: ()=> Custproviderlist(), transition: Transition.leftToRight),
    GetPage(name: verifyemailproPage, page: ()=> Verifyemailpropage(), transition: Transition.rightToLeft),
    GetPage(name: addserviceproPage, page: ()=> Addservicepro() , transition: Transition.downToUp),
    GetPage(name: custBookingPage, page: ()=> Custbookingpage() , transition:  Transition.rightToLeft) ,
    GetPage(name: custViewBookingPage, page: ()=> Custviewbookingpage() , transition: Transition.rightToLeft)

  ];
}