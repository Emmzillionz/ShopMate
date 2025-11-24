import 'package:flutter/material.dart';

class Products {
  final String id;
  final String name;
  final String description;
  final String imagePath;
  final double price;
  final double? wasPrice;
  final int? review;
  final double? rating;
  final bool bestSeller;
  final bool blackFriday;
  final bool trending;

  Products({
    this.review,
    this.rating,
    this.wasPrice,
    required this.id,
    required this.name,
    required this.description,
    required this.imagePath,
    required this.price,
    this.bestSeller = false,
    this.blackFriday = false,
    this.trending = false,
  });
}

class ProductModel extends ChangeNotifier {
  final List<Products> _products = [
    Products(
        wasPrice: 40,
        trending: true,
        review: 26,
        rating: 3.5,
        id: "A1",
        name: "Shirt",
        description: "Best Vintage shirt in Town",
        imagePath: "assets/images/models.jpg",
        price: 36.45),
    Products(
        wasPrice: 50,review: 120,
        rating: 4.5,
        id: "A2",
        name: "Shoe",
        description: "Best soccer shoe in Town",
        imagePath: "assets/images/5%_sale.jpg",
        price: 40.00),
    Products(
        wasPrice: 90,
        blackFriday: true,
        review: 200,
        rating: 4.3,
        id: "A3",
        name: "Cap",
        description: "Best face cap in Town",
        imagePath: "assets/images/fashion_sale.jpg",
        price: 66.50),
    Products(
        rating: 4.0,
        review: 88,
        wasPrice: 60,
        bestSeller: true,
        id: "A4",
        name: "Trouser",
        description: "Best baggy Trouser in Town",
        imagePath: "assets/images/summer_sales.jpg",
        price: 25.45),
  ];
  final bool _isLoading = false;
  bool get isLoading => _isLoading;

  final int _cartItemCount = 0;

  int get cartItemCount => _cartItemCount;

  final bool _fave = false;

  bool get fave => _fave;

  List<Products> get products => _products;

  void favorite() {
    _fave != _fave;
    notifyListeners();
  }
}
