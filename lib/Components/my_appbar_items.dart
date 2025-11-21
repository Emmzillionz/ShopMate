import 'package:appmate/Models/bottom_appbar_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Constants/app_text.dart';

class AppBarItems extends StatelessWidget {
  const AppBarItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BottomAppBarModel>(
      builder: (context, model, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(model.totalIndex, (index) {
            final item = model.appBarItems[index];
            final icon = item[0] as IconData;
            final label = item[1] as String;
            final isSelected = model.currentIndex == index;

            return GestureDetector(
              onTap: () {
                model.latestPage(index);
              },
              child: Column(
                children: [
                  Icon(
                    icon,
                    color: isSelected ? color.kSecondaryColor : Colors.grey,
                  ),
                  Text(
                    label,
                    style: TextStyle(
                      color: isSelected ? color.kSecondaryColor : Colors.grey,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            );
          }),
        );
      },
    );
  }
}
