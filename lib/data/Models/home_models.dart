import 'package:flutter/material.dart';

class BrandFilter {
  final String label;
  final IconData? icon;
  final String? asset;
  final bool isSelected;

  const BrandFilter({
    required this.label,
    this.icon,
    this.asset,
    this.isSelected = false,
  });
}

class CarCardData {
  final String name;
  final double rating;
  final String availability;
  final String seats;
  final String price;
  final String image;
  final bool favorite;
  final String description;
  final String range;
  final String acceleration;
  final String power;
  final List<String> features;
  final List<String> gallery;

  const CarCardData({
    required this.name,
    required this.rating,
    required this.availability,
    required this.seats,
    required this.price,
    required this.image,
    this.favorite = false,
    this.description = '',
    this.range = '',
    this.acceleration = '',
    this.power = '',
    this.features = const [],
    this.gallery = const [],
  });
}

class BottomNavItemData {
  final IconData icon;
  final String label;
  final bool isActive;

  const BottomNavItemData({
    required this.icon,
    required this.label,
    this.isActive = false,
  });
}
