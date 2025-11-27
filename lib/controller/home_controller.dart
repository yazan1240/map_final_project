import 'dart:convert';

import 'package:final_project/data/models/home_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  bool isLoading = true;

  String greetingSubtitle = '';
  String greetingName = '';
  String searchTitle = '';
  String searchSubtitle = '';
  String topRatedTitle = '';
  String mostPopularTitle = '';

  List<BrandFilter> brands = const [];
  List<CarCardData> topRatedCars = const [];
  List<CarCardData> mostPopularCars = const [];
  List<BottomNavItemData> navItems = const [];

  @override
  void onInit() {
    super.onInit();
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/data/homepage.json',
      );
      final Map<String, dynamic> data =
          json.decode(jsonString) as Map<String, dynamic>;

      greetingSubtitle = data['user']?['greeting'] ?? '';
      greetingName = data['user']?['name'] ?? '';

      searchTitle = data['searchCard']?['title'] ?? '';
      searchSubtitle = data['searchCard']?['subtitle'] ?? '';

      final sections = data['sections'] as Map<String, dynamic>? ?? {};
      topRatedTitle = sections['topRated']?['title'] ?? 'Top Rated Cars';
      mostPopularTitle =
          sections['mostPopular']?['title'] ?? 'Most Popular Cars';

      brands = _mapBrands(data['brands'] as List<dynamic>? ?? []);
      topRatedCars = _mapCars(sections['topRated']?['cars'] as List<dynamic>?);
      mostPopularCars = _mapCars(
        sections['mostPopular']?['cars'] as List<dynamic>?,
      );
      navItems = _mapNavItems(data['navItems'] as List<dynamic>? ?? []);
    } catch (e) {
      debugPrint('Failed to load homepage data: $e');
    } finally {
      isLoading = false;
      update();
    }
  }

  List<BrandFilter> _mapBrands(List<dynamic> list) {
    return list
        .map(
          (item) => BrandFilter(
            label: item['label'] ?? '',
            icon: _iconFromString(item['icon']),
            asset: item['asset'],
            isSelected: item['isSelected'] ?? false,
          ),
        )
        .toList();
  }

  List<CarCardData> _mapCars(List<dynamic>? list) {
    if (list == null) return [];
    return list
        .map(
          (item) => CarCardData(
            name: item['name'] ?? '',
            rating: (item['rating'] as num?)?.toDouble() ?? 0,
            availability: item['availability'] ?? '',
            seats: item['seats'] ?? '',
            price: item['price'] ?? '',
            image: item['image'] ?? '',
            favorite: item['favorite'] ?? false,
            description: (item['details']?['description'] ?? '') as String,
            range: (item['details']?['range'] ?? '') as String,
            acceleration: (item['details']?['acceleration'] ?? '') as String,
            power: (item['details']?['power'] ?? '') as String,
            features: ((item['details']?['features']) as List<dynamic>? ?? [])
                .map((feature) => feature.toString())
                .toList(),
            gallery: ((item['details']?['gallery']) as List<dynamic>? ?? [])
                .map((image) => image.toString())
                .toList(),
          ),
        )
        .toList();
  }

  List<BottomNavItemData> _mapNavItems(List<dynamic> list) {
    return list
        .map(
          (item) => BottomNavItemData(
            icon: _iconFromString(item['icon']) ?? Icons.circle_outlined,
            label: item['label'] ?? '',
            isActive: item['isActive'] ?? false,
          ),
        )
        .toList();
  }

  IconData? _iconFromString(String? name) {
    if (name == null) return null;
    const mapping = <String, IconData>{
      'apps': Icons.apps,
      'directions_car_filled_outlined': Icons.directions_car_filled_outlined,
      'flash_on_outlined': Icons.flash_on_outlined,
      'shield_moon_outlined': Icons.shield_moon_outlined,
      'message_outlined': Icons.message_outlined,
      'card_travel': Icons.card_travel,
      'eco': Icons.eco,
      'favorite_border': Icons.favorite_border,
      'person_outline': Icons.person_outline,
    };
    return mapping[name];
  }
}
