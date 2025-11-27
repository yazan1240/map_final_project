import 'package:final_project/controller/home_controller.dart';
import 'package:final_project/core/constant/color.dart';
import 'package:final_project/core/constant/imageassets.dart';
import 'package:final_project/view/screens/car_detail.dart';
import 'package:final_project/view/widgets/car_sections.dart';
import 'package:final_project/view/widgets/home_bottom_nav.dart';
import 'package:final_project/view/widgets/top_brands_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePgae extends StatelessWidget {
  const HomePgae({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (controller) {
        if (controller.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          backgroundColor: Colors.grey.shade50,
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 24,
                    ),
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.black,
                            child: Image.asset(
                              AppImageAsset.logo,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.greetingSubtitle,
                                style: const TextStyle(color: Colors.grey),
                              ),
                              Text(
                                controller.greetingName,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.notifications_outlined),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 18,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    controller.searchTitle,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    controller.searchSubtitle,
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            IconButton(
                              onPressed: () {},
                              style: IconButton.styleFrom(
                                backgroundColor: AppColor.green,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              icon: const Icon(
                                Icons.search,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      TopBrandsBar(brands: controller.brands),
                      const SizedBox(height: 24),
                      CarSection(
                        title: controller.topRatedTitle,
                        cars: controller.topRatedCars,
                        onCarTap: (car) {
                          Get.to(() => CarDetailPage(car: car));
                        },
                      ),
                      const SizedBox(height: 24),
                      CarSection(
                        title: controller.mostPopularTitle,
                        cars: controller.mostPopularCars,
                        onCarTap: (car) {
                          Get.to(() => CarDetailPage(car: car));
                        },
                      ),
                      const SizedBox(height: 90),
                    ],
                  ),
                ),
                HomeBottomNav(items: controller.navItems),
              ],
            ),
          ),
        );
      },
    );
  }
}
