import 'package:final_project/data/models/home_models.dart';
import 'package:flutter/material.dart';

class CarSpecsGrid extends StatelessWidget {
  final CarCardData car;

  const CarSpecsGrid({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final specs = [
      _SpecTile(title: 'Range', value: car.range),
      _SpecTile(title: 'Acceleration', value: car.acceleration),
      _SpecTile(title: 'Power', value: car.power),
      _SpecTile(title: 'Seats', value: car.seats),
    ];

    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 92,
      ),
      itemCount: specs.length,
      itemBuilder: (context, index) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              specs[index].title,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 8),
            Text(
              specs[index].value,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpecTile {
  final String title;
  final String value;

  const _SpecTile({required this.title, required this.value});
}
