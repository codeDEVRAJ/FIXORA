import 'package:fixora/features/serviceprovider/model/ProProfileModel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProProfileApi{
   final SupabaseClient supabaseClient;
   ProProfileApi(this.supabaseClient);
   Future<ProProfileModel?> getProviderData() async{
      final user = await supabaseClient.auth.currentUser;
      if(user == null){
         return null;
      }
      final response = await supabaseClient.from("Provider").select().eq("id", user.id).single();
      if(response == null){
         return null;
      }
     return ProProfileModel.fromJson(response);

   }

   Future<void> getProLogOut() async{
      await supabaseClient.auth.signOut();
   }


  
}