import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  final List _productItems = [
    ["Bags", Colors.amber],
    ["Clothes", Colors.blue],
    ["Shoes", Colors.green],
    ["Cap", Colors.pink]
  ];

  get productItems => _productItems;
  final List _catItems = [];

  get cartItems => _catItems;

  void addProductItems(int index) {
    final product = _productItems[index];
    final count = _catItems.where((item)=> item == product);
    if (count.length >= 2){
      print("it as reach max");
    }else{
      _catItems.add(product);
    }
    notifyListeners();
  }

  void removeProductItems(int index) {
    _catItems.removeAt(index);
    notifyListeners();
  }
}
