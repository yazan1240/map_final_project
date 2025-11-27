import 'package:final_project/core/constant/color.dart';
import 'package:final_project/data/models/home_models.dart';
import 'package:flutter/material.dart';

class HomeBottomNav extends StatelessWidget {
  final List<BottomNavItemData> items;

  const HomeBottomNav({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: items.map((item) => _NavItem(data: item)).toList(),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final BottomNavItemData data;

  const _NavItem({required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isActive) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
        decoration: BoxDecoration(
          color: AppColor.green,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Icon(data.icon, color: Colors.black),
            const SizedBox(width: 6),
            Text(
              data.label,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(data.icon, color: Colors.white),
        const SizedBox(height: 4),
        Text(
          data.label,
          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12),
        ),
      ],
    );
  }
}
