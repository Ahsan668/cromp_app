# Cromp App - Implementation Guide

This guide will help you understand and extend the Cromp shoe store application.

## 🎯 Overview

The app is built with:
- **Flutter** - UI framework
- **BLoC Pattern** - State management (MVI architecture)
- **Clean Architecture** - Separation of concerns
- **Material Design 3** - Modern UI components

## 📚 Understanding the Architecture

### MVI (Model-View-Intent) Pattern

The app follows MVI architecture which consists of:

1. **Model** - Represents the state
2. **View** - Displays the state (Flutter widgets)
3. **Intent** - User actions that trigger state changes

### Clean Architecture Layers

```
┌─────────────────────────────────────┐
│      Presentation Layer             │
│  (UI, BLoC, Pages, Widgets)         │
├─────────────────────────────────────┤
│      Domain Layer                   │
│  (Entities, Use Cases, Repositories)│
├─────────────────────────────────────┤
│      Data Layer                     │
│  (API, Database, Models)            │
└─────────────────────────────────────┘
```

## 🔧 How to Add New Features

### 1. Adding a New Screen

**Example: Adding a "Order History" page**

#### Step 1: Create the entity (Domain Layer)
```dart
// lib/domain/entities/order.dart
import 'package:equatable/equatable.dart';

class Order extends Equatable {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final double totalAmount;
  final DateTime orderDate;
  final String status;

  const Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
    required this.status,
  });

  @override
  List<Object?> get props => [id, userId, items, totalAmount, orderDate, status];
}
```

#### Step 2: Create BLoC (Presentation Layer)
```dart
// lib/presentation/bloc/orders/orders_event.dart
abstract class OrdersEvent extends Equatable {
  const OrdersEvent();
  @override
  List<Object> get props => [];
}

class LoadOrdersEvent extends OrdersEvent {}

// lib/presentation/bloc/orders/orders_state.dart
abstract class OrdersState extends Equatable {
  const OrdersState();
  @override
  List<Object> get props => [];
}

class OrdersInitial extends OrdersState {}
class OrdersLoading extends OrdersState {}
class OrdersLoaded extends OrdersState {
  final List<Order> orders;
  const OrdersLoaded(this.orders);
  @override
  List<Object> get props => [orders];
}
class OrdersError extends OrdersState {
  final String message;
  const OrdersError(this.message);
  @override
  List<Object> get props => [message];
}

// lib/presentation/bloc/orders/orders_bloc.dart
class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  OrdersBloc() : super(OrdersInitial()) {
    on<LoadOrdersEvent>(_onLoadOrders);
  }

  Future<void> _onLoadOrders(
    LoadOrdersEvent event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrdersLoading());
    try {
      // Load orders from repository
      final orders = []; // Get from repository
      emit(OrdersLoaded(orders));
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }
}
```

#### Step 3: Create the page
```dart
// lib/presentation/pages/orders/orders_page.dart
class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersBloc()..add(LoadOrdersEvent()),
      child: Scaffold(
        appBar: CustomAppBar(title: 'Order History'),
        body: BlocBuilder<OrdersBloc, OrdersState>(
          builder: (context, state) {
            if (state is OrdersLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is OrdersLoaded) {
              return ListView.builder(
                itemCount: state.orders.length,
                itemBuilder: (context, index) {
                  // Build order item
                },
              );
            } else if (state is OrdersError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
```

### 2. Adding a New Custom Widget

**Example: Rating Widget**

```dart
// lib/presentation/widgets/rating_widget.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class RatingWidget extends StatelessWidget {
  final double rating;
  final int maxRating;
  final double size;
  final Color? color;
  final bool showValue;

  const RatingWidget({
    super.key,
    required this.rating,
    this.maxRating = 5,
    this.size = 20,
    this.color,
    this.showValue = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(maxRating, (index) {
          return Icon(
            index < rating.floor()
                ? Icons.star
                : index < rating
                    ? Icons.star_half
                    : Icons.star_border,
            size: size,
            color: color ?? AppColors.warningLight,
          );
        }),
        if (showValue) ...[
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(fontSize: size * 0.7),
          ),
        ],
      ],
    );
  }
}
```

### 3. Implementing API Integration

#### Step 1: Create the model (Data Layer)
```dart
// lib/data/models/product_model.dart
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/product.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.brand,
    required super.description,
    required super.price,
    super.originalPrice,
    required super.images,
    required super.category,
    required super.sizes,
    required super.colors,
    super.rating,
    super.reviewCount,
    super.isNew,
    super.isFeatured,
    super.discount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}
```

#### Step 2: Create the data source
```dart
// lib/data/datasources/product_remote_data_source.dart
import 'package:dio/dio.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProductById(String id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await dio.get('/products');
      final List<dynamic> data = response.data;
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException('Failed to fetch products');
    }
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    try {
      final response = await dio.get('/products/$id');
      return ProductModel.fromJson(response.data);
    } catch (e) {
      throw ServerException('Failed to fetch product');
    }
  }
}
```

#### Step 3: Create the repository
```dart
// lib/domain/repositories/product_repository.dart
import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/product.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getProducts();
  Future<Either<Failure, Product>> getProductById(String id);
}

// lib/data/repositories/product_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/error/exceptions.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Product>>> getProducts() async {
    try {
      final products = await remoteDataSource.getProducts();
      return Right(products);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, Product>> getProductById(String id) async {
    try {
      final product = await remoteDataSource.getProductById(id);
      return Right(product);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error occurred'));
    }
  }
}
```

#### Step 4: Create use case
```dart
// lib/domain/usecases/get_products.dart
import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProducts implements UseCase<List<Product>, NoParams> {
  final ProductRepository repository;

  GetProducts(this.repository);

  @override
  Future<Either<Failure, List<Product>>> call(NoParams params) async {
    return await repository.getProducts();
  }
}
```

#### Step 5: Update BLoC to use use case
```dart
class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final GetProducts getProducts;

  ProductsBloc({required this.getProducts}) : super(ProductsInitial()) {
    on<LoadProductsEvent>(_onLoadProducts);
  }

  Future<void> _onLoadProducts(
    LoadProductsEvent event,
    Emitter<ProductsState> emit,
  ) async {
    emit(ProductsLoading());
    
    final result = await getProducts(NoParams());
    
    result.fold(
      (failure) => emit(ProductsError(failure.message)),
      (products) => emit(ProductsLoaded(products)),
    );
  }
}
```

## 🎨 Theming Guide

### Using Theme Colors in Widgets

```dart
// Get current theme
final isDark = Theme.of(context).brightness == Brightness.dark;

// Use theme colors
Container(
  color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
  child: Text(
    'Hello',
    style: TextStyle(
      color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
    ),
  ),
)
```

### Adding New Colors

Edit `lib/core/theme/app_colors.dart`:

```dart
class AppColors {
  // Add your new color
  static const Color customColor = Color(0xFF123456);
  
  // For theme-specific colors
  static const Color customColorLight = Color(0xFF123456);
  static const Color customColorDark = Color(0xFF654321);
}
```

## 🧪 Testing

### Unit Testing BLoC

```dart
// test/presentation/bloc/theme_bloc_test.dart
void main() {
  late ThemeBloc themeBloc;
  late MockSharedPreferences mockSharedPreferences;

  setUp(() {
    mockSharedPreferences = MockSharedPreferences();
    themeBloc = ThemeBloc(sharedPreferences: mockSharedPreferences);
  });

  test('initial state should be ThemeState with light mode', () {
    expect(themeBloc.state, const ThemeState(themeMode: ThemeMode.light));
  });

  blocTest<ThemeBloc, ThemeState>(
    'emits dark theme when ToggleThemeEvent is added',
    build: () => themeBloc,
    act: (bloc) => bloc.add(ToggleThemeEvent()),
    expect: () => [const ThemeState(themeMode: ThemeMode.dark)],
  );
}
```

## 🔐 Best Practices

### 1. State Management
- Keep BLoCs focused on single responsibility
- Use events for user actions
- Use states to represent UI states
- Always handle loading, success, and error states

### 2. Widget Organization
- Keep widgets small and reusable
- Extract complex widgets into separate files
- Use const constructors when possible
- Pass callbacks instead of BLoC instances to widgets

### 3. Error Handling
- Always handle errors gracefully
- Show user-friendly error messages
- Log errors for debugging
- Use Either type for operations that can fail

### 4. Performance
- Use const constructors
- Avoid rebuilding entire widget trees
- Use ListView.builder for long lists
- Cache images and data when appropriate

## 📱 Running the App

### Development
```bash
flutter run
```

### Release Build
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## 🐛 Common Issues

### Issue: Theme not persisting
**Solution**: Ensure SharedPreferences is initialized in main.dart

### Issue: BLoC not updating UI
**Solution**: Wrap widget with BlocBuilder or BlocConsumer

### Issue: Navigation not working
**Solution**: Ensure MaterialApp is at the root and context is correct

## 📖 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [BLoC Library](https://bloclibrary.dev)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Material Design 3](https://m3.material.io)

---

**Happy Coding! 🚀**
