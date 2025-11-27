import 'package:flutter/material.dart';

class CarGallery extends StatelessWidget {
  final List<String> images;

  const CarGallery({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 90,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) => ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            images[index],
            width: 120,
            height: 90,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
