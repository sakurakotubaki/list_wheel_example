import 'package:flutter/material.dart';

class LuxuryBag {
  final String id;
  final String brandName;
  final String productName;
  final String imageUrl;
  final String price;
  final Color brandColor;

  const LuxuryBag({
    required this.id,
    required this.brandName,
    required this.productName,
    required this.imageUrl,
    required this.price,
    this.brandColor = Colors.black,
  });
}
