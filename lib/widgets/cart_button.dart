import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../pages/cart_page.dart';

// Shopping bag icon with a counter. It rebuilds whenever the cart changes.
class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        return IconButton(
          tooltip: 'Cart',
          onPressed: () => Navigator.pushNamed(context, CartPage.routeName),
          icon: Badge(
            isLabelVisible: cart.totalCount > 0,
            label: Text('${cart.totalCount}'),
            child: const Icon(Icons.shopping_bag_outlined),
          ),
        );
      },
    );
  }
}
