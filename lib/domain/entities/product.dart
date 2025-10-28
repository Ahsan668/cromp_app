import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final String brand;
  final String description;
  final double price;
  final double? originalPrice;
  final List<String> images;
  final String category;
  final List<String> sizes;
  final List<String> colors;
  final double rating;
  final int reviewCount;
  final bool isNew;
  final bool isFeatured;
  final String? discount;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.images,
    required this.category,
    required this.sizes,
    required this.colors,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.isNew = false,
    this.isFeatured = false,
    this.discount,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        brand,
        description,
        price,
        originalPrice,
        images,
        category,
        sizes,
        colors,
        rating,
        reviewCount,
        isNew,
        isFeatured,
        discount,
      ];
}
