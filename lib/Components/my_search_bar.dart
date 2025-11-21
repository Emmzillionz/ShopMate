import 'package:flutter/material.dart';

import '../Constants/app_text.dart';


class MySearchBar extends StatelessWidget {
  const MySearchBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      constraints: const BoxConstraints(maxHeight: 45, minHeight: 45),
      elevation: const WidgetStatePropertyAll(0),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      backgroundColor: WidgetStatePropertyAll(color.kAshColor),
      leading: const Icon(
        Icons.search_outlined,
        color: Colors.grey,
      ),
      hintText: 'Search',
    );
  }
}