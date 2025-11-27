import 'package:final_project/controller/onBoarding_controller.dart';
import 'package:final_project/core/constant/color.dart';
import 'package:final_project/view/onboarding/custtombuttononboarding.dart';
import 'package:final_project/view/onboarding/dotcontroller.dart';
import 'package:final_project/view/onboarding/slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnBoardingControllerImp());
    return Scaffold(
      backgroundColor: AppColor.black,
      body: SafeArea(
        //minimum: const EdgeInsets.only(top: 100),
        child: Column(
          children: [
            Expanded(flex: 4, child: CustomSliderOnBoarding()),

            Expanded(
              flex: 1,
              child: Column(
                children: [
                  CustomDotControllerOnBoarding(),
                  SizedBox(height: 10),
                  Spacer(flex: 2),
                  CustomButtonOnBoarding(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
