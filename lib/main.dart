import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_spend/login_screen.dart';
import 'package:smart_spend/services/storage_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'controllers/expense_controller.dart';
import 'screens/home_screen.dart';
import 'supabase_keys.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: SupabaseKeys.supabaseUrl,
    anonKey: SupabaseKeys.supabaseAnonKey,
  );
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
   MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(ExpenseController());
    return GetMaterialApp(
      title: 'Smart Spend',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Color(0xFFF5F5F5),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          centerTitle: false,
        ),
      ),
      home: FutureBuilder<bool>(
        future: StorageService.getLoginStatus(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
          return snapshot.data == true ? HomeScreen() : LoginScreen();
        },
      ),
    );
  }
}
