import 'package:final_project/core/constant/color.dart';
import 'package:final_project/data/models/home_models.dart';
import 'package:flutter/material.dart';

class TopBrandsBar extends StatelessWidget {
  final List<BrandFilter> brands;

  const TopBrandsBar({super.key, required this.brands});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Top Brands',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'View All',
                style: TextStyle(color: AppColor.green),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: brands
                .map(
                  (brand) => Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: _BrandChip(data: brand),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _BrandChip extends StatelessWidget {
  final BrandFilter data;

  const _BrandChip({required this.data});

  @override
  Widget build(BuildContext context) {
    final Color borderColor = data.isSelected
        ? AppColor.green
        : Colors.grey.withOpacity(0.2);
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: data.isSelected
                ? AppColor.green.withOpacity(0.15)
                : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: borderColor),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Center(
            child: data.asset != null
                ? ClipOval(child: Image.asset(data.asset!, fit: BoxFit.cover))
                : Icon(
                    data.icon,
                    color: data.isSelected
                        ? AppColor.green
                        : Colors.grey.shade700,
                  ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          data.label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: data.isSelected ? FontWeight.bold : FontWeight.w500,
            color: Colors.grey.shade800,
          ),
        ),
      ],
    );
  }
}
