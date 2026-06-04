import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase/supabase.dart';
class AuthApi{
  late final SupabaseClient supabaseClient;
  AuthApi(this.supabaseClient);

  Future<AuthResponse> login(String email, String password) async{
    final AuthResponse response = await supabaseClient.auth.signInWithPassword(email : email ,password: password) ;
    return response;
  }

  Future<AuthResponse> signup(
      String email,
      String password,
      String city,
      String name,
      String role,
      String phone,
      String address,
      String pincode,
      String photolink)async{
    final AuthResponse response = await supabaseClient.auth.signUp(email :email ,  password: password , data: {

        "city": city,
        "name": name,
        "role": role,
        "phone": phone,
        "address": address,
        "pincode": pincode,
        "photolink": photolink

    });
    return response;
  }
}