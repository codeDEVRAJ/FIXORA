import 'package:fixora/features/customer/model/CustProfileModel.dart';
import 'package:fixora/features/customer/model/custservicemodel.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
class CustProfileApi{
  final SupabaseClient supabaseClient;
  CustProfileApi(this.supabaseClient);

  Future<CustProfileModel?> getUserData() async{
    final user = supabaseClient.auth.currentUser;
    if(user == null){
      return null;
    }
    final data = await supabaseClient.from('Customer').select().eq('id', user.id).single();
    if(data.isEmpty){
      return null;
    }
    return CustProfileModel.fromJson(data);
  }

  Future<void> CustLogOut() async{
    await supabaseClient.auth.signOut();
  }

}