import 'package:final_project/controller/onBoarding_controller.dart';
import 'package:final_project/core/constant/color.dart';
import 'package:final_project/data/static/onBoarding_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSliderOnBoarding extends GetView<OnBoardingControllerImp> {
  const CustomSliderOnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller.pageController,
      onPageChanged: (val) {
        controller.onPageChanged(val);
      },
      itemCount: onBoardingList.length,
      itemBuilder: (context, i) => Column(
        children: [
          /* 
          */
          const SizedBox(height: 80),
          Image.asset(
            onBoardingList[i].image!,
            height: 400,
            width: Get.width,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 10),
          Text(
            onBoardingList[i].title!,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: AppColor.green,
            ),
          ),
          const SizedBox(height: 10),

          Container(
            width: double.infinity,
            alignment: Alignment.center,
            child: Text(
              onBoardingList[i].body!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                height: 2,
                color: AppColor.green,
                fontWeight: FontWeight.w400,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
