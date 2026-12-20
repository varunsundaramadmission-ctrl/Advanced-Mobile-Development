class FoodItem {
  final String id;
  final String name;
  final String description;
  final String category;
  final double price;
  final String emoji;

  const FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.emoji,
  });
}

const sampleFoods = <FoodItem>[
  FoodItem(id: 'f1', name: 'Margherita Pizza', description: 'Classic cheese and tomato', category: 'Pizza', price: 249, emoji: '🍕'),
  FoodItem(id: 'f2', name: 'Farmhouse Pizza', description: 'Vegetables and mozzarella', category: 'Pizza', price: 329, emoji: '🍕'),
  FoodItem(id: 'f3', name: 'Veg Burger', description: 'Crispy patty with fresh lettuce', category: 'Burgers', price: 149, emoji: '🍔'),
  FoodItem(id: 'f4', name: 'Paneer Burger', description: 'Spiced paneer patty', category: 'Burgers', price: 189, emoji: '🍔'),
  FoodItem(id: 'f5', name: 'Masala Fries', description: 'Golden fries with seasoning', category: 'Sides', price: 99, emoji: '🍟'),
  FoodItem(id: 'f6', name: 'Cold Coffee', description: 'Chilled coffee drink', category: 'Drinks', price: 119, emoji: '🥤'),
];
