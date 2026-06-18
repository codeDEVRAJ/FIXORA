import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:get/get.dart';
import 'package:supabase/supabase.dart';
import 'package:fixora/features/serviceprovider/auth/api/AuthApipro.dart';
class AuthControllerPro extends GetxController{
  late final AuthApiPro authApiPro;
  RxBool isLoginLoading = false.obs;
  RxBool isSignUpLoading = false.obs;

  @override
  void onInit()async {
    authApiPro = AuthApiPro(SupabaseService.supabaseClient);
    super.onInit();
  }


  Future<void> LoginPro(String email , String password)async{
    isLoginLoading.value = true;
    final AuthResponse response = await authApiPro.loginPro(email, password);
    isLoginLoading.value = false;
  }

  Future<void> SignUpPro(String email , String password , String name , String phone , String photolink , String role , String servicecategory, String adhaarcard , String pancard, String address, String profession , String certification)async{
    isSignUpLoading.value = true;
    final AuthResponse authResponse = await authApiPro.signUpPro(email, password, name, phone, photolink, role, servicecategory, adhaarcard, pancard, address, profession ,certification) ;
    isSignUpLoading.value = false;
  }
  Future<void> SignOutPro() async{
    await authApiPro.signOutPro();
  }


}