import 'package:flutter/cupertino.dart';

class OnboardModel extends ChangeNotifier {
// list of there title, description, Image
  final List _onboardItems = [
    ["assets/images/new_onboard1.png",
      "Welcome to ShopMate",
      "Discover a world of shopping at your fingertips-curated deals, endless variety, and seamless checkout await.",
    ],
    ["assets/images/onboard2.jpeg",
      "Shop Smarter, Faster",
      "Browse personalizes recommendations, track prices in real-time, and enjoy exclusive discounts tailored just for you.",
    ],
    ["assets/images/onboard3.jpeg",
      "Secure & Effortless Delivery",
      "Pay safely with one tap, track your orders live, and get doorstep delivery-shopping made simple and reliable.",
    ]
  ];

  // List of onboardScreen
get onboardItems=> _onboardItems;

  int _currentPageIndex = 0;

  // Public getter for the current 0-based index
  int get currentPageIndex => _currentPageIndex;

  // Public getter for total pages (used by the indicator)
  int get totalPages => onboardItems.length;

  // Method to update the index and notify listeners
  void updatePageIndex(int index) {
    _currentPageIndex = index;
    notifyListeners();
  }
  final _pageController = PageController();

}
