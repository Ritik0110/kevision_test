import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../UI/common_widgets/common_snack_bars.dart';
import '../../services/network_api_services.dart';
import '../../utils/app_routes.dart';
import '../../utils/app_urls.dart';
import '../../utils/app_variables.dart';

class LoginController extends GetxController {
  final userNameControl = TextEditingController();
  final passwordControl = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final service = NetWorkApiService();

  var isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }



  void login() async{
    if (formKey.currentState!.validate()) {

      var resp = await service.postApi(url: AppUrls.login,body: {
        "username": userNameControl.text,
        "password": passwordControl.text,
        "expiresInMins":30
      });
      print(resp);
      var pref = await SharedPreferences.getInstance();
      pref.setString(AppVariables.userId, resp['id'].toString());
      if(resp['accessToken']!= null){
        CommonSnackBars.commonToastMessage("Login successful");
        Get.offAllNamed(AppRoutes.homeScreen);
      }
    }

  }
  
  @override
  void onClose() {
    userNameControl.dispose();
    passwordControl.dispose();
    super.onClose();
  }
}
