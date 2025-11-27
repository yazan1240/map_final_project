import 'package:flutter/material.dart';

class CarFeatureChips extends StatelessWidget {
  final List<String> features;

  const CarFeatureChips({super.key, required this.features});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: features
          .map(
            (feature) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                feature,
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ),
          )
          .toList(),
    );
  }
}
