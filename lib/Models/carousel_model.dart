import 'dart:async';

import 'package:appmate/Components/my_carousel.dart';
import 'package:flutter/material.dart';
import '../Constants/app_text.dart';

late final AppTextStyle style;

class CarouselModel extends ChangeNotifier {
  late final List<String> _carouselImage = [
    "assets/images/5%_sale.jpg",
    "assets/images/biggest_sales.jpg",
    "assets/images/black_friday.jpg",
    "assets/images/fashion_sale.jpg",
    "assets/images/freepik1.jpg",
  ];

  get carousel => _carouselImage;
}
