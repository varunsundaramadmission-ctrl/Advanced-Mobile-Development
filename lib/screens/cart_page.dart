import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'checkout_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: cart.items.isEmpty
          ? const Center(child: Text('Your cart is empty. Add something tasty!'))
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    children: cart.items.map((line) => ListTile(
                      title: Text(line.item.name),
                      subtitle: Text('₹${line.subtotal.toStringAsFixed(2)}'),
                      leading: Text(line.item.emoji, style: const TextStyle(fontSize: 26)),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () => context.read<CartProvider>().decrement(line.item.id),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text('${line.quantity}'),
                          IconButton(
                            onPressed: () => context.read<CartProvider>().add(line.item),
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                          IconButton(
                            onPressed: () => context.read<CartProvider>().remove(line.item.id),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                    )).toList(),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text('Total: ₹${cart.total.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => Navigator.push(
                            context, MaterialPageRoute(builder: (_) => const CheckoutPage())),
                          child: const Text('Proceed to checkout'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
