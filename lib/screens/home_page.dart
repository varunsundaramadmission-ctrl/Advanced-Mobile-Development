import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/food_item.dart';
import '../providers/cart_provider.dart';
import '../services/device_service.dart';
import 'cart_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _category = 'All';
  String _status = 'Choose an option to use device features.';
  File? _selectedImage;
  bool _busy = false;

  Future<void> _getLocation() async {
    setState(() {
      _busy = true;
      _status = 'Requesting location permission...';
    });
    try {
      final position = await DeviceService().getCurrentLocation();
      if (!mounted) return;
      setState(() => _status =
          'Location: ${position.latitude.toStringAsFixed(5)}, ${position.longitude.toStringAsFixed(5)}');
    } catch (e) {
      if (mounted) setState(() => _status = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _chooseImage(ImageSource source) async {
    try {
      final image = await DeviceService().pickImage(source);
      if (!mounted || image == null) return;
      setState(() {
        _selectedImage = File(image.path);
        _status = 'Image selected successfully.';
      });
    } catch (e) {
      if (mounted) setState(() => _status = 'Image selection failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final categories = ['All', ...sampleFoods.map((f) => f.category).toSet()];
    final foods = sampleFoods
        .where((food) => _category == 'All' || food.category == _category)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('FoodieGo 🍽️', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'Open cart',
            onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => const CartPage())),
            icon: Badge(
              label: Text('${cart.itemCount}'),
              isLabelVisible: cart.itemCount > 0,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFFFE4D6),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Good food, good mood!', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text('Explore the menu and build your demo order.'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text('Device features', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: _busy ? null : _getLocation,
                icon: const Icon(Icons.location_on_outlined),
                label: const Text('Get location'),
              ),
              OutlinedButton.icon(
                onPressed: () => _chooseImage(ImageSource.camera),
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Camera'),
              ),
              OutlinedButton.icon(
                onPressed: () => _chooseImage(ImageSource.gallery),
                icon: const Icon(Icons.photo_library_outlined),
                label: const Text('Gallery'),
              ),
            ],
          ),
          if (_busy) const LinearProgressIndicator(),
          Text(_status, style: Theme.of(context).textTheme.bodySmall),
          if (_selectedImage != null) ...[
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(_selectedImage!, height: 150, fit: BoxFit.cover),
            ),
          ],
          const SizedBox(height: 18),
          const Text('Explore menu', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: categories.map((category) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(category),
                  selected: _category == category,
                  onSelected: (_) => setState(() => _category = category),
                ),
              )).toList(),
            ),
          ),
          const SizedBox(height: 8),
          ...foods.map((food) => Card(
            child: ListTile(
              leading: Text(food.emoji, style: const TextStyle(fontSize: 30)),
              title: Text(food.name, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text('${food.description}\n₹${food.price.toStringAsFixed(0)}'),
              isThreeLine: true,
              trailing: IconButton(
                tooltip: 'Add ${food.name}',
                onPressed: () {
                  context.read<CartProvider>().add(food);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${food.name} added to cart')),
                  );
                },
                icon: const Icon(Icons.add_circle, color: Colors.deepOrange),
              ),
            ),
          )),
        ],
      ),
    );
  }
}
