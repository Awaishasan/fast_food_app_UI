import '../models/category_model.dart';
import '../models/food_model.dart';
import '../models/user_model.dart';

class MockDataService {
  MockDataService._();

  static final UserModel currentUser = UserModel(
    uid: 'u1',
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '',
    address: '',
    photoUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxzZWFyY2h8M3x8dXNlcnxlbnwwfHwwfHw%3D&auto=format&fit=crop&w=500&q=60',
    createdAt: DateTime.now(),
  );

  static final List<Category> categories = [
    Category(id: 'c1', name: 'Burger King', iconPath: 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80'),
    Category(id: 'c2', name: 'Pizza Hut', iconPath: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80'),
    Category(id: 'c3', name: 'Starbucks', iconPath: 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80'),
    Category(id: 'c4', name: 'McDonalds', iconPath: 'https://images.unsplash.com/photo-1541592106381-b31e9677c0e5?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80'),
    Category(id: 'c5', name: 'Dunkin', iconPath: 'https://images.unsplash.com/photo-1551024601-bec78aea704b?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80'),
    Category(id: 'c6', name: 'Subway', iconPath: 'https://images.unsplash.com/photo-1509722747041-616f39b57569?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80'),
  ];

  static final List<String> bannerImages = [
    'https://images.unsplash.com/photo-1550547660-d9450f859349?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', // Burger banner
    'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', // Pizza banner
    'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', // Food mix
  ];

  static final List<FoodModel> products = [
    // Burgers
    FoodModel(
      id: 'p1',
      name: 'Classic Cheeseburger',
      description: 'Juicy beef patty with melted cheese, fresh lettuce, tomato, and our secret sauce in a toasted brioche bun.',
      price: 8.99,
      image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.8,
      category: 'c1',
      deliveryTime: '15-20 min',
      isPopular: true,
    ),
    FoodModel(
      id: 'p2',
      name: 'Double Decker',
      description: 'Two pure beef patties, double cheese, onions, pickles, and mustard.',
      price: 12.49,
      image: 'https://images.unsplash.com/photo-1586190848861-99aa4a171e90?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.9,
      category: 'c1',
      deliveryTime: '20-25 min',
      isPopular: true,
    ),
    FoodModel(
      id: 'p3',
      name: 'Spicy Chicken Burger',
      description: 'Crispy fried chicken breast with spicy mayo, jalapeños, and lettuce.',
      price: 9.99,
      image: 'https://images.unsplash.com/photo-1615719413546-198b25453f85?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.6,
      category: 'c1',
      deliveryTime: '15-20 min',
    ),
    
    // Pizzas
    FoodModel(
      id: 'p4',
      name: 'Pepperoni Pizza',
      description: 'Classic pizza with rich tomato sauce, mozzarella cheese, and loaded with pepperoni slices.',
      price: 14.99,
      image: 'https://images.unsplash.com/photo-1628840042765-356cda07504e?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.7,
      category: 'c2',
      deliveryTime: '25-30 min',
      isPopular: true,
    ),
    FoodModel(
      id: 'p5',
      name: 'Margherita Pizza',
      description: 'Traditional Neapolitan pizza with San Marzano tomato sauce, fresh mozzarella, and basil.',
      price: 12.99,
      image: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.5,
      category: 'c2',
      deliveryTime: '20-25 min',
    ),
    
    // Drinks
    FoodModel(
      id: 'p6',
      name: 'Iced Cola',
      description: 'Chilled refreshing cola with ice and a slice of lemon.',
      price: 2.99,
      image: 'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.2,
      category: 'c3',
      deliveryTime: '5-10 min',
      isPopular: true,
    ),
    FoodModel(
      id: 'p7',
      name: 'Berry Smoothie',
      description: 'Fresh mixed berries blended with yogurt and honey.',
      price: 5.49,
      image: 'https://images.unsplash.com/photo-1610970881699-44a5587ce578?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.8,
      category: 'c3',
      deliveryTime: '5-10 min',
    ),
    
    // Fries
    FoodModel(
      id: 'p8',
      name: 'Loaded Fries',
      description: 'Crispy french fries topped with melted cheese, bacon bits, and jalapeños.',
      price: 6.99,
      image: 'https://images.unsplash.com/photo-1541592106381-b31e9677c0e5?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.9,
      category: 'c4',
      deliveryTime: '10-15 min',
      isPopular: true,
    ),
    FoodModel(
      id: 'p9',
      name: 'Classic Fries',
      description: 'Golden crispy potato fries with sea salt.',
      price: 3.99,
      image: 'https://images.unsplash.com/photo-1576107232684-1279f3908581?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.6,
      category: 'c4',
      deliveryTime: '10-15 min',
    ),
  ];
}
