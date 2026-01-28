import 'package:go_router/go_router.dart';
import '../screens/consumer/consumer_home_screen.dart';
import '../screens/shop_owner/shop_owner_dashboard.dart';
import '../screens/shared/shops_screen.dart';
import '../screens/shared/cart_screen.dart';
import '../screens/shared/complaints_screen.dart';
import '../screens/shared/profile_screen.dart';
import '../screens/shop_owner/products_screen.dart';
import '../screens/shop_owner/vendor_orders_screen.dart';
import '../screens/shop_owner/shop_settings_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        // This will be handled by the main app based on role
        return const ConsumerHomeScreen();
      },
    ),
    // Consumer routes
    GoRoute(
      path: '/home',
      builder: (context, state) => const ConsumerHomeScreen(),
    ),
    GoRoute(
      path: '/shops',
      builder: (context, state) => const ShopsScreen(),
    ),
    GoRoute(
      path: '/cart',
      builder: (context, state) => const CartScreen(),
    ),
    GoRoute(
      path: '/complaints',
      builder: (context, state) => const ComplaintsScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    // Shop Owner routes
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const ShopOwnerDashboard(),
    ),
    GoRoute(
      path: '/products',
      builder: (context, state) => const ProductsScreen(),
    ),
    GoRoute(
      path: '/vendor-orders',
      builder: (context, state) => const VendorOrdersScreen(),
    ),
    GoRoute(
      path: '/shop-settings',
      builder: (context, state) => const ShopSettingsScreen(),
    ),
  ],
);
