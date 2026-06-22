class AppStrings {
  AppStrings._();

  static const String appName = 'QuickBite';
  static const String appTagline = 'Delicious food, fast delivery';

  // Onboarding
  static const List<String> onboardTitles = [
    'Fast Delivery',
    'Fresh & Tasty',
    'Easy Ordering',
  ];
  static const List<String> onboardDescs = [
    'Get your favourite meals delivered\nto your doorstep in minutes.',
    'We source the freshest ingredients\nfor every meal you order.',
    'Browse, pick & order your food\nin just a few taps.',
  ];

  // Auth
  static const String login = 'Login';
  static const String signup = 'Sign Up';
  static const String email = 'Email Address';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String fullName = 'Full Name';
  static const String forgotPassword = 'Forgot Password?';
  static const String dontHaveAccount = "Don't have an account? ";
  static const String alreadyHaveAccount = 'Already have an account? ';
  static const String continueWithGoogle = 'Continue with Google';
  static const String continueWithFacebook = 'Continue with Facebook';
  static const String orContinueWith = 'or continue with';

  // Home
  static const String goodMorning = 'Good Morning!';
  static const String deliverTo = 'Deliver to';
  static const String searchHint = 'Search food, restaurants...';
  static const String categories = 'Restaurants';
  static const String featuredDeals = 'Featured Deals';
  static const String popularItems = 'Popular Items';
  static const String seeAll = 'See All';

  // Cart
  static const String myCart = 'My Cart';
  static const String cartEmpty = 'Your cart is empty';
  static const String cartEmptyDesc = 'Add some delicious food to your cart!';
  static const String subtotal = 'Subtotal';
  static const String deliveryFee = 'Delivery Fee';
  static const String total = 'Total';
  static const String proceedToCheckout = 'Proceed to Checkout';

  // Checkout
  static const String checkout = 'Checkout';
  static const String deliveryAddress = 'Delivery Address';
  static const String paymentMethod = 'Payment Method';
  static const String orderSummary = 'Order Summary';
  static const String placeOrder = 'Place Order';
  static const String cashOnDelivery = 'Cash on Delivery';
  static const String creditCard = 'Credit / Debit Card';

  // Success
  static const String orderPlaced = 'Order Placed!';
  static const String orderPlacedDesc =
      'Your order has been placed successfully.\nWe\'ll notify you when it\'s on the way!';
  static const String trackOrder = 'Track Order';
  static const String backToHome = 'Back to Home';

  // Profile
  static const String profile = 'Profile';
  static const String orderHistory = 'Order History';
  static const String myOrders = 'My Orders';
  static const String logout = 'Logout';
  static const String editProfile = 'Edit Profile';

  // Order status
  static const String pending = 'Pending';
  static const String preparing = 'Preparing';
  static const String onTheWay = 'On the Way';
  static const String delivered = 'Delivered';
  static const String cancelled = 'Cancelled';
}
