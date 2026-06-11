import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/features/customer/auth/api/AuthApi.dart';
import 'package:supabase/supabase.dart';
import 'package:get/get.dart';
class AuthController extends GetxController{
  late AuthApi authApi;
  RxBool isLoginLoading = false.obs;
  RxBool isSignUpLoading = false.obs;
  @override
  void onInit() {
    super.onInit();
    authApi = AuthApi(SupabaseService.supabaseClient);
  }

  Future<void> login(String email , String password) async{
      isLoginLoading.value = true;
      final AuthResponse response = await authApi.login(email, password);
      isLoginLoading.value = false;

  }
  Future<void> signup(String name , String email,String password,
      String pincode ,
      String address , String phone , String role , String photolink , String city
      ) async{
    isSignUpLoading.value = true;
    final AuthResponse response = await authApi.signup( email, password ,city , name, role ,phone ,address,pincode , photolink );
    Get.snackbar(
      "Check Email",
      "We have sent a confirmation email. Please verify your account.",
      snackPosition: SnackPosition.BOTTOM,
    );
    isSignUpLoading.value = false;

  }
}