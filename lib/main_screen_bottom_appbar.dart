import 'package:appmate/Constants/app_text.dart';
import 'package:appmate/Models/bottom_appbar_model.dart';
import 'package:appmate/Screens/Home/home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Components/my_appbar_items.dart';

class MainScreenBottomAppbar extends StatefulWidget {
  const MainScreenBottomAppbar({super.key});

  @override
  State<MainScreenBottomAppbar> createState() => _MainScreenBottomAppbarState();
}

class _MainScreenBottomAppbarState extends State<MainScreenBottomAppbar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: BottomAppBar(
        shape: const AutomaticNotchedShape(StadiumBorder()),
        height: 68,
        elevation: 1,
        color: color.kBackgroundColor,
        child: const AppBarItems(),
      ),
      body:  Consumer<BottomAppBarModel>(
        builder: (context, model, child) {
          if (model.currentIndex == 0) return const HomeScreen();
          if (model.currentIndex == 1) return const Center(child: Text("Cart"));
          if (model.currentIndex == 2) return const Center(child: Text("Wishlist"));
          return const Center(child: Text("Account"));
        },
      ),
    );
  }
}
