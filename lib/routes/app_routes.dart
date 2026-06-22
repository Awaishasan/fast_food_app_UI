import 'package:flutter/material.dart';
import '../models/food_model.dart';
import '../models/category_model.dart';

// Screens
import '../views/screens/splash_screen.dart';
import '../views/screens/onboarding_screen.dart';
import '../views/screens/login_screen.dart';
import '../views/screens/signup_screen.dart';
import '../views/screens/home_screen.dart';
import '../views/screens/main_layout.dart';
import '../views/screens/category_screen.dart';
import '../views/screens/product_list_screen.dart';
import '../views/screens/product_detail_screen.dart';
import '../views/screens/cart_screen.dart';
import '../views/screens/checkout_screen.dart';
import '../views/screens/order_success_screen.dart';
import '../views/screens/profile_screen.dart';
import '../views/screens/edit_profile_screen.dart';
import '../views/screens/order_history_screen.dart';
import '../views/screens/favorites_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String mainLayout = '/main'; 
  static const String home = '/home';
  static const String category = '/category';
  static const String productList = '/product_list';
  static const String productDetail = '/product_detail';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String orderSuccess = '/order_success';
  static const String profile = '/profile';
  static const String editProfile = '/edit_profile';
  static const String orderHistory = '/order_history';
  static const String favorites = '/favorites';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case mainLayout:
        return MaterialPageRoute(builder: (_) => const MainLayout());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case category:
        return MaterialPageRoute(builder: (_) => const CategoryScreen());
      case productList:
        final category = settings.arguments as Category?;
        return MaterialPageRoute(builder: (_) => ProductListScreen(initialCategory: category));
      case productDetail:
        final product = settings.arguments as FoodModel;
        return MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product));
      case cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case checkout:
        return MaterialPageRoute(builder: (_) => const CheckoutScreen());
      case orderSuccess:
        return MaterialPageRoute(builder: (_) => const OrderSuccessScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      case orderHistory:
        return MaterialPageRoute(builder: (_) => const OrderHistoryScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
