import 'package:flutter/material.dart';

class AppSettings {
  final double englishFontSize;
  final double zuluFontSize;
  final String englishFontFamily;
  final String zuluFontFamily;
  final FontWeight englishFontWeight;
  final FontWeight zuluFontWeight;
  final Color englishTextColor;
  final Color zuluTextColor;
  final String backgroundType;
  final Color backgroundColor;
  final String backgroundImagePath;
  final String backgroundGifPath;
  final double brightness;
  final List<String> favorites; // Changed from List<int> to List<String>
  final bool showAds;
  final bool sideBySideLayout;

  AppSettings({
    this.englishFontSize = 16.0,
    this.zuluFontSize = 16.0,
    this.englishFontFamily = 'Roboto',
    this.zuluFontFamily = 'Roboto',
    this.englishFontWeight = FontWeight.normal,
    this.zuluFontWeight = FontWeight.normal,
    this.englishTextColor = Colors.black,
    this.zuluTextColor = Colors.black,
    this.backgroundType = 'color',
    this.backgroundColor = Colors.white,
    this.backgroundImagePath = '',
    this.backgroundGifPath = '',
    this.brightness = 1.0,
    this.favorites = const [], // Now List<String>
    this.showAds = true,
    this.sideBySideLayout = true,
  });

  AppSettings copyWith({
    double? englishFontSize,
    double? zuluFontSize,
    String? englishFontFamily,
    String? zuluFontFamily,
    FontWeight? englishFontWeight,
    FontWeight? zuluFontWeight,
    Color? englishTextColor,
    Color? zuluTextColor,
    String? backgroundType,
    Color? backgroundColor,
    String? backgroundImagePath,
    String? backgroundGifPath,
    double? brightness,
    List<String>? favorites, // Changed to List<String>
    bool? showAds,
    bool? sideBySideLayout,
  }) {
    return AppSettings(
      englishFontSize: englishFontSize ?? this.englishFontSize,
      zuluFontSize: zuluFontSize ?? this.zuluFontSize,
      englishFontFamily: englishFontFamily ?? this.englishFontFamily,
      zuluFontFamily: zuluFontFamily ?? this.zuluFontFamily,
      englishFontWeight: englishFontWeight ?? this.englishFontWeight,
      zuluFontWeight: zuluFontWeight ?? this.zuluFontWeight,
      englishTextColor: englishTextColor ?? this.englishTextColor,
      zuluTextColor: zuluTextColor ?? this.zuluTextColor,
      backgroundType: backgroundType ?? this.backgroundType,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      backgroundImagePath: backgroundImagePath ?? this.backgroundImagePath,
      backgroundGifPath: backgroundGifPath ?? this.backgroundGifPath,
      brightness: brightness ?? this.brightness,
      favorites: favorites ?? this.favorites, // Now List<String>
      showAds: showAds ?? this.showAds,
      sideBySideLayout: sideBySideLayout ?? this.sideBySideLayout,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'englishFontSize': englishFontSize,
      'zuluFontSize': zuluFontSize,
      'englishFontFamily': englishFontFamily,
      'zuluFontFamily': zuluFontFamily,
      'englishFontWeight': englishFontWeight.index,
      'zuluFontWeight': zuluFontWeight.index,
      'englishTextColor': englishTextColor.value,
      'zuluTextColor': zuluTextColor.value,
      'backgroundType': backgroundType,
      'backgroundColor': backgroundColor.value,
      'backgroundImagePath': backgroundImagePath,
      'backgroundGifPath': backgroundGifPath,
      'brightness': brightness,
      'favorites': favorites, // Now List<String>
      'showAds': showAds,
      'sideBySideLayout': sideBySideLayout,
    };
  }

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    // Handle migration from old int favorites to new string favorites
    List<String> favorites = [];
    if (json['favorites'] != null) {
      if (json['favorites'] is List<int>) {
        // Convert from old int format to new string format
        favorites = (json['favorites'] as List<int>).map((e) => e.toString()).toList();
      } else if (json['favorites'] is List<String>) {
        favorites = List<String>.from(json['favorites']);
      }
    }
    
    return AppSettings(
      englishFontSize: json['englishFontSize'] ?? 16.0,
      zuluFontSize: json['zuluFontSize'] ?? 16.0,
      englishFontFamily: json['englishFontFamily'] ?? 'Roboto',
      zuluFontFamily: json['zuluFontFamily'] ?? 'Roboto',
      englishFontWeight: FontWeight.values[json['englishFontWeight'] ?? 3],
      zuluFontWeight: FontWeight.values[json['zuluFontWeight'] ?? 3],
      englishTextColor: Color(json['englishTextColor'] ?? Colors.black.value),
      zuluTextColor: Color(json['zuluTextColor'] ?? Colors.black.value),
      backgroundType: json['backgroundType'] ?? 'color',
      backgroundColor: Color(json['backgroundColor'] ?? Colors.white.value),
      backgroundImagePath: json['backgroundImagePath'] ?? '',
      backgroundGifPath: json['backgroundGifPath'] ?? '',
      brightness: json['brightness'] ?? 1.0,
      favorites: favorites,
      showAds: json['showAds'] ?? true,
      sideBySideLayout: json['sideBySideLayout'] ?? true,
    );
  }
}
