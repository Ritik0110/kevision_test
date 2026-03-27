import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:levision_test/services/initial_bindings.dart';
import 'package:levision_test/utils/app_routes.dart';
import 'package:levision_test/utils/app_variables.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  final pref = await SharedPreferences.getInstance();
  String data = pref.getString(AppVariables.userId) ?? "";
  AppVariables.isLoggedIn = data.trim().isEmpty ? false : true;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      getPages: AppRoutes.pages,
      initialRoute: AppVariables.isLoggedIn
          ? AppRoutes.homeScreen
          : AppRoutes.login,
      initialBinding: InitialBindings(),
    );
  }
}
