import 'package:appmate/Tests/My_Provider_Practice/cart_provider.dart';
import 'package:appmate/Tests/My_Provider_Practice/cart_screen.dart';
import 'package:appmate/Tests/My_Provider_Practice/counter_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Models/carousel_model.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          Consumer<CounterModel>(
            builder: (context, index, child) {
              return Text("page ${index.counter}",
                  style: const TextStyle(fontSize: 30));
            },
          ),
          SizedBox(
            height: 15,
          ),
          IconButton(
              onPressed: () {
                context.read<CounterModel>().decrement();
              },
              icon: Icon(Icons.exposure_minus_1)),
          Consumer<CounterModel>(
            builder: (context, provider, child) {
              return SwitchListTile(
                value: provider.isDarkMode,
                onChanged: (value) => provider.toggleTheme(),
              );
            },
          ),
          Consumer<CartModel>(
            builder: (context, provider, child) {
              return Column(
                children: List.generate(
                  provider.productItems.length,
                  (index) => ListTile(
                    onTap: () {
                      context.read<CartModel>().addProductItems(index);
                    },
                    title: Text(provider.productItems[index][0]),
                    tileColor: provider.productItems[index][1],
                  ),
                ),
              );
            },
          )
        ]),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            // context.read<CounterModel>().increment();
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ));
          },
          child: const Icon(Icons.add)),
    );
  }
}
