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
    final response = await supabaseClient.from('Customer').select().eq('id', user.id).single();
    if(response.isEmpty){
      return null;
    }
    return CustProfileModel.fromJson(response);
  }

  Future<void> CustLogOut() async{
    await supabaseClient.auth.signOut();
  }

Future<int> getTotalBooking() async{
    final user = supabaseClient.auth.currentUser;

    if(user == null)return 0;
    try{
        final response = await supabaseClient.from('booking_completed').select().eq('complete', true).eq('customer_id', user.id);
        int total = 0;
        if(response != null){
          total = response.length;
        }
        return total;
    }
    catch(e){
      print(e);
      return 0;
    }
}

}