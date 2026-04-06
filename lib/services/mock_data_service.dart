import '../models/category_model.dart';
import '../models/product_model.dart';
import '../models/user_model.dart';

class MockDataService {
  MockDataService._();

  static final User currentUser = User(
    id: 'u1',
    name: 'John Doe',
    email: 'john.doe@example.com',
    profileImageUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxzZWFyY2h8M3x8dXNlcnxlbnwwfHwwfHw%3D&auto=format&fit=crop&w=500&q=60',
  );

  static final List<Category> categories = [
    Category(id: 'c1', name: 'Burger', iconPath: '🍔'),
    Category(id: 'c2', name: 'Pizza', iconPath: '🍕'),
    Category(id: 'c3', name: 'Drinks', iconPath: '🥤'),
    Category(id: 'c4', name: 'Fries', iconPath: '🍟'),
    Category(id: 'c5', name: 'Donut', iconPath: '🍩'),
    Category(id: 'c6', name: 'Hotdog', iconPath: '🌭'),
  ];

  static final List<String> bannerImages = [
    'https://images.unsplash.com/photo-1550547660-d9450f859349?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', // Burger banner
    'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', // Pizza banner
    'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80', // Food mix
  ];

  static final List<Product> products = [
    // Burgers
    Product(
      id: 'p1',
      name: 'Classic Cheeseburger',
      description: 'Juicy beef patty with melted cheese, fresh lettuce, tomato, and our secret sauce in a toasted brioche bun.',
      price: 8.99,
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.8,
      reviews: 324,
      categoryId: 'c1',
      isFeatured: true,
      isPopular: true,
    ),
    Product(
      id: 'p2',
      name: 'Double Decker',
      description: 'Two pure beef patties, double cheese, onions, pickles, and mustard.',
      price: 12.49,
      imageUrl: 'https://images.unsplash.com/photo-1586190848861-99aa4a171e90?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.9,
      reviews: 210,
      categoryId: 'c1',
      isPopular: true,
    ),
    Product(
      id: 'p3',
      name: 'Spicy Chicken Burger',
      description: 'Crispy fried chicken breast with spicy mayo, jalapeños, and lettuce.',
      price: 9.99,
      imageUrl: 'https://images.unsplash.com/photo-1615719413546-198b25453f85?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.6,
      reviews: 156,
      categoryId: 'c1',
    ),
    
    // Pizzas
    Product(
      id: 'p4',
      name: 'Pepperoni Pizza',
      description: 'Classic pizza with rich tomato sauce, mozzarella cheese, and loaded with pepperoni slices.',
      price: 14.99,
      imageUrl: 'https://images.unsplash.com/photo-1628840042765-356cda07504e?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.7,
      reviews: 412,
      categoryId: 'c2',
      isFeatured: true,
      isPopular: true,
    ),
    Product(
      id: 'p5',
      name: 'Margherita Pizza',
      description: 'Traditional Neapolitan pizza with San Marzano tomato sauce, fresh mozzarella, and basil.',
      price: 12.99,
      imageUrl: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.5,
      reviews: 189,
      categoryId: 'c2',
    ),
    
    // Drinks
    Product(
      id: 'p6',
      name: 'Iced Cola',
      description: 'Chilled refreshing cola with ice and a slice of lemon.',
      price: 2.99,
      imageUrl: 'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.2,
      reviews: 98,
      categoryId: 'c3',
      isPopular: true,
    ),
    Product(
      id: 'p7',
      name: 'Berry Smoothie',
      description: 'Fresh mixed berries blended with yogurt and honey.',
      price: 5.49,
      imageUrl: 'https://images.unsplash.com/photo-1610970881699-44a5587ce578?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.8,
      reviews: 145,
      categoryId: 'c3',
    ),
    
    // Fries
    Product(
      id: 'p8',
      name: 'Loaded Fries',
      description: 'Crispy french fries topped with melted cheese, bacon bits, and jalapeños.',
      price: 6.99,
      imageUrl: 'https://images.unsplash.com/photo-1541592106381-b31e9677c0e5?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.9,
      reviews: 267,
      categoryId: 'c4',
      isFeatured: true,
      isPopular: true,
    ),
    Product(
      id: 'p9',
      name: 'Classic Fries',
      description: 'Golden crispy potato fries with sea salt.',
      price: 3.99,
      imageUrl: 'https://images.unsplash.com/photo-1576107232684-1279f3908581?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80',
      rating: 4.6,
      reviews: 310,
      categoryId: 'c4',
    ),
  ];
}
