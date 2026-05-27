import 'package:fixora/Home.dart';
import 'package:get/get.dart';

class RouteName{
  static const String homePage = "/homePage";


  static String getLoginPage () => homePage;


  static List<GetPage> routes = [
    GetPage(name: homePage, page: ()=> Home())
  ];
}