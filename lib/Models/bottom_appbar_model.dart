import 'package:flutter/material.dart';

class BottomAppBarModel extends ChangeNotifier {
  final List _appBarItems = [
    [Icons.home, "Home"],
    [Icons.shopping_cart_outlined, "Cart"],
    [Icons.favorite_border_outlined, "Wishlist"],
    [Icons.account_circle_outlined, "Account"],
  ];

  get appBarItems => _appBarItems;

  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  int get totalIndex => _appBarItems.length;

  void latestPage(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}
