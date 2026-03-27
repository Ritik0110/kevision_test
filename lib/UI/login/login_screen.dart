import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../controllers/login_control/login_controller.dart';
import '../../utils/asset_utils.dart';
import '../common_widgets/common_button.dart';
import '../common_widgets/common_textfield.dart';
import '../common_widgets/custom_text.dart';
import '../../utils/extension/extension.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.put(LoginController());
    final bool isKeyboardVisible = MediaQuery.of(context).viewInsets.bottom > 0;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  20.sizedBoxHeight,
                  Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      height: isKeyboardVisible ? 140 : 280,
                      curve: Curves.easeInOut,
                      child: SvgPicture.asset(IconUtils.loginIcon),
                    ),
                  ),
                  10.sizedBoxHeight,
                  CustomText.boldText(
                    title: "Login",
                    fontSize: 30,
                    isCenter: false,
                    color: Colors.black,
                  ),
                  25.sizedBoxHeight,
                  CommonTextFormField(
                    title: "UserName",
                    hintText: "UserName",
                    isTitle: true,
                    controller: controller.userNameControl,
                    prefix: const Icon(Icons.person_outline, size: 22, color: Colors.grey),
                    validator: (value) {
                      // if (value?.isValidEmail!=null) {
                      //   return "Enter a Valid Email Address";
                      // }
                      return null;
                    },
                    circleRadius: 8,
                  ),
                  15.sizedBoxHeight,
                  Obx(() => CommonTextFormField(
                        title: "Password",
                        hintText: "Password",
                        controller: controller.passwordControl,
                        showText: !controller.isPasswordVisible.value,
                        prefix: const Icon(Icons.lock_outline, size: 22, color: Colors.grey),
                        suffix: IconButton(
                          icon: Icon(
                            controller.isPasswordVisible.value
                                ? Icons.visibility
                                : Icons.visibility_off_outlined,
                            size: 20,
                            color: Colors.grey,
                          ),
                          onPressed: controller.togglePasswordVisibility,
                        ),
                        validator: (value) {
                          /*if (value?.isValidPassword != null) {
                            return "Enter a valid password";
                          }*/
                          return null;
                        },
                        circleRadius: 8,
                      )),
                  // Forgot Password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {

                      },
                      child: CustomText.mediumText(
                        title: "Forgot Password?",
                        fontSize: 14,
                        color: const Color(0xFFE91E63),
                      ),
                    ),
                  ),
                  20.sizedBoxHeight,
                  // Login Button
                  CommonButton(
                    textLabel: "Login",
                    btnWidth: double.infinity,
                    buttonColor: const Color(0xFFE91E63),
                    txtCol: Colors.white,
                    onPressed: controller.login,
                    boldCol: true,
                    rounded: 10,
                    btnHeight: 55,
                  ),
                  30.sizedBoxHeight,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
