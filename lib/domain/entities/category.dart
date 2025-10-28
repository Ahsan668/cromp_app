import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final String id;
  final String name;
  final String icon;
  final int productCount;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
    this.productCount = 0,
  });

  @override
  List<Object?> get props => [id, name, icon, productCount];
}
