import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase/supabase.dart';
class AuthApiPro{
  final SupabaseClient supabaseClient;
  AuthApiPro(this.supabaseClient);


  Future<AuthResponse> loginPro(String email , String password) async{
    final AuthResponse response = await supabaseClient.auth.signInWithPassword(email:email,password: password);
    return response;
  }
  Future<AuthResponse> signUpPro(String email, String password , String name , String phone , String photolink , String role ,String servicecategory , String adhaarcard,String pancard , String address, String profession , String certification)async{
    final AuthResponse response =await supabaseClient.auth.signUp(email:email,password: password, data: {
      'name' : name,
      'phone':phone,
      'photolink' :photolink,
      'role':role,
      'servicecategory':servicecategory,
      'adhaarcard':adhaarcard,
      'pancard':pancard,
      'address':address ,
      'profession' :profession,
      'certification' : certification
    }) ;
    return response;
  }


  Future<void> signOutPro()async{
    await supabaseClient.auth.signOut();
  }
}