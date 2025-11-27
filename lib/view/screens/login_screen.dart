import 'package:final_project/core/constant/color.dart';
import 'package:final_project/core/constant/imageassets.dart';
import 'package:final_project/view/screens/homepgae.dart';
import 'package:final_project/view/widgets/button.dart';
import 'package:final_project/view/widgets/inputbox.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColor.black,
                AppColor.green.withOpacity(0.15),
                AppColor.black,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    width: 200,
                    height: 200,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.05),
                      border: Border.all(
                        color: AppColor.green.withOpacity(0.4),
                      ),
                    ),
                    child: Image.asset(AppImageAsset.logo, fit: BoxFit.contain),
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Welcome back',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Enter your details to start your car rental journey with ease.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 40),
                InputBox(
                  label: 'Full name',
                  icon: Icons.person_outline,
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 20),
                InputBox(
                  label: 'Mobile number',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                ),
                const SizedBox(height: 32),
                Button(
                  text: 'Sign in',
                  onPressed: () {
                    Get.to(() => const HomePgae());
                  },
                  color: AppColor.green,
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Need help? Contact support',
                    style: TextStyle(color: AppColor.white70),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
