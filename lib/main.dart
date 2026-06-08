import 'package:fixora/config/supabase_service/supabaseService.dart';
import 'package:fixora/route/RouteName.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:fixora/theme/AppTheme.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase/supabase.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync<SupabaseService>(() async => SupabaseService());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Fixora',
      debugShowCheckedModeBanner: false,
      theme:  ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppPallete.offWhite,
        appBarTheme: AppBarTheme(
          color: AppPallete.transparent,
        ),
        colorScheme: ColorScheme(brightness: Brightness.light,
            primary: AppPallete.primary,
            onPrimary: AppPallete.onPrimary,
            secondary: AppPallete.textSecondary,
            onSecondary: AppPallete.textSecondary,
            error: AppPallete.error,
            onError: AppPallete.info,
            surface: AppPallete.surfaceColor,
            onSurface: AppPallete.softSurface)  ,
        textTheme: GoogleFonts.interTextTheme(
          Theme.of(context).textTheme,
        ),

      ),
      initialRoute: RouteName.authcheckPage,
      getPages: RouteName.routes,
    );
  }
}
