import 'package:final_project/core/constant/color.dart';
import 'package:final_project/data/models/home_models.dart';
import 'package:final_project/view/widgets/car_detail/car_detail_header.dart';
import 'package:final_project/view/widgets/car_detail/car_feature_chips.dart';
import 'package:final_project/view/widgets/car_detail/car_gallery.dart';
import 'package:final_project/view/widgets/car_detail/car_specs_grid.dart';
import 'package:flutter/material.dart';

class CarDetailPage extends StatelessWidget {
  final CarCardData car;

  const CarDetailPage({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        title: const Text(
          'Car Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CarDetailHeader(car: car),
            const SizedBox(height: 24),
            Text(
              car.description,
              style: const TextStyle(height: 1.4, fontSize: 15),
            ),
            const SizedBox(height: 24),
            const Text(
              'Specifications',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            CarSpecsGrid(car: car),
            const SizedBox(height: 24),
            const Text(
              'Highlights',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            CarFeatureChips(features: car.features),
            const SizedBox(height: 24),
            const Text(
              'Gallery',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            CarGallery(images: car.gallery),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.green,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Text(
                'Book this car',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
