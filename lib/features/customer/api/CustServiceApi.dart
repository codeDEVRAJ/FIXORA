import 'package:fixora/features/customer/model/custservicemodel.dart';
import 'package:supabase/supabase.dart';
class CustServiceApi{
 late final SupabaseClient supabaseClient;

 CustServiceApi(this.supabaseClient);


 Future<List<CustServiceModel>?> getServicesData() async{
   final session  =  supabaseClient.auth.currentSession;
   if(session != null){
     final user = supabaseClient.auth.currentUser;
     if(user != null){
       final response = await supabaseClient.from("services").select(''' * , Provider(*)''');
       print(response);
       if(response.isEmpty){
         return [];
       }
       response.shuffle();
       return (response as List).map((e) => CustServiceModel.fromJson(e)).toList();
     }
   }
   
 }
 
 Future<List<CustServiceModel>?>getListByCategory(String category)async{
   final session  =  supabaseClient.auth.currentSession;
   if(session != null){
     final user = supabaseClient.auth.currentUser;
     if(user != null){
       final response = await supabaseClient.from("services").select(''' * , Provider(*)''').eq('serv_category', category);
       print(response);
       if(response.isNotEmpty){
         return (response as List).map((e) => CustServiceModel.fromJson(e)).toList();
       }
       return [];
     }
   }
 }

 Future<List<CustServiceModel>?>getListBySearch(String query)async{
   final session  =  supabaseClient.auth.currentSession;
   if(session != null){
     final user = supabaseClient.auth.currentUser;
     if(user != null){
       final response = await supabaseClient.from("services").select(''' * , Provider(*)''').or('serv_title.ilike.%$query%,serv_category.ilike.%$query%');
       print(response);
       if(response.isNotEmpty){
         return (response as List).map((e) => CustServiceModel.fromJson(e)).toList();
       }
       return [];
     }
   }
 }

}