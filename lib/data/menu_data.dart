// Sample menu data
import '../models/menu_item.dart';

final List<MenuItem> menuItems = [
  // Appetizers
  MenuItem(
    id: 'app1',
    name: 'Caesar Salad',
    description: 'Fresh romaine lettuce with parmesan and croutons',
    price: 8.99,
    category: 'Appetizer',
    imageUrl: '/placeholder.svg?height=200&width=200',
  ),
  MenuItem(
    id: 'app2',
    name: 'Garlic Bread',
    description: 'Toasted bread with garlic butter and herbs',
    price: 5.99,
    category: 'Appetizer',
    imageUrl: '/placeholder.svg?height=200&width=200',
  ),
  MenuItem(
    id: 'app3',
    name: 'Chicken Wings',
    description: 'Crispy wings with your choice of sauce',
    price: 12.99,
    category: 'Appetizer',
    imageUrl: '/placeholder.svg?height=200&width=200',
  ),
  
  // Main Courses
  MenuItem(
    id: 'main1',
    name: 'Grilled Salmon',
    description: 'Fresh Atlantic salmon with lemon butter sauce',
    price: 24.99,
    category: 'Main Course',
    imageUrl: '/placeholder.svg?height=200&width=200',
  ),
  MenuItem(
    id: 'main2',
    name: 'Ribeye Steak',
    description: '12oz premium ribeye with garlic mashed potatoes',
    price: 32.99,
    category: 'Main Course',
    imageUrl: '/placeholder.svg?height=200&width=200',
  ),
  MenuItem(
    id: 'main3',
    name: 'Chicken Alfredo',
    description: 'Fettuccine pasta with creamy alfredo sauce',
    price: 18.99,
    category: 'Main Course',
    imageUrl: '/placeholder.svg?height=200&width=200',
  ),
  MenuItem(
    id: 'main4',
    name: 'Vegetable Stir Fry',
    description: 'Fresh vegetables with teriyaki sauce and rice',
    price: 15.99,
    category: 'Main Course',
    imageUrl: '/placeholder.svg?height=200&width=200',
  ),
  
  // Desserts
  MenuItem(
    id: 'des1',
    name: 'Chocolate Lava Cake',
    description: 'Warm chocolate cake with vanilla ice cream',
    price: 8.99,
    category: 'Dessert',
    imageUrl: '/placeholder.svg?height=200&width=200',
  ),
  MenuItem(
    id: 'des2',
    name: 'Cheesecake',
    description: 'New York style cheesecake with berry compote',
    price: 7.99,
    category: 'Dessert',
    imageUrl: '/placeholder.svg?height=200&width=200',
  ),
  
  // Beverages
  MenuItem(
    id: 'bev1',
    name: 'Fresh Lemonade',
    description: 'Homemade lemonade with mint',
    price: 3.99,
    category: 'Beverage',
    imageUrl: '/placeholder.svg?height=200&width=200',
  ),
  MenuItem(
    id: 'bev2',
    name: 'Iced Coffee',
    description: 'Cold brew coffee with ice',
    price: 4.99,
    category: 'Beverage',
    imageUrl: '/placeholder.svg?height=200&width=200',
  ),
];
