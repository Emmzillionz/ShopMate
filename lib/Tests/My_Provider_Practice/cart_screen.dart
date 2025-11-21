import 'package:appmate/Tests/My_Provider_Practice/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Consumer<CartModel>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(provider.cartItems[index][0]),
                tileColor: provider.cartItems[index][1],
                onTap: () {
                  context.read<CartModel>().removeProductItems(index);
                },
              );
            },
            itemCount: provider.cartItems.length,
          );
        },
      ),
    );
  }
}
