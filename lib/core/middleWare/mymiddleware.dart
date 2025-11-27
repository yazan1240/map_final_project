import 'package:final_project/core/constant/routes.dart';
import 'package:final_project/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class MyMiddleWare extends GetMiddleware {
  @override
  int? get priority => 1;

  Myservices myservices = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    if (myservices.sharedPreferences.getString("onBoarding") == "1") {
      return const RouteSettings(name: AppRoute.login);
    }
    return null;
  }
}
