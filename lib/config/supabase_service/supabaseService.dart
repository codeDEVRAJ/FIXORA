import 'package:fixora/config/App_Config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get/get.dart';
class SupabaseService extends GetxService{
  @override
  void onInit() async{
    await Supabase.initialize(url: appUrl, anonKey: appKey);
    super.onInit();
  }

  static final SupabaseClient supabaseClient = Supabase.instance.client;
}