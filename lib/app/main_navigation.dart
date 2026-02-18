import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/user.dart';
import '../screens/consumer/consumer_home_screen.dart';
import '../screens/shop_owner/shop_owner_dashboard.dart';
import '../screens/shared/shops_screen.dart';
import '../screens/shared/cart_screen.dart';
import '../screens/shared/complaints_screen.dart';
import '../screens/shared/profile_screen.dart';
import '../screens/shop_owner/products_screen.dart';
import '../screens/shop_owner/vendor_orders_screen.dart';
import '../screens/shop_owner/shop_settings_screen.dart';
import '../widgets/bottom_navigation.dart';
import '../widgets/app_drawer.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final isShopOwner = appProvider.activeRole == UserRole.shopOwner;

        // Handle pending tab switch from provider
        if (appProvider.pendingTabSwitch != null) {
          final targetIndex = appProvider.pendingTabSwitch!;
          if (targetIndex < _getScreens(isShopOwner).length) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() => _currentIndex = targetIndex);
                appProvider.consumeTabSwitch();
              }
            });
          } else {
            appProvider.consumeTabSwitch();
          }
        }

        // Reset index when role changes
        if (_currentIndex >= _getScreens(isShopOwner).length) {
          _currentIndex = 0;
        }

        final screens = _getScreens(isShopOwner);

        return Scaffold(
          drawer: const AppDrawer(),
          body: IndexedStack(
            index: _currentIndex,
            children: screens,
          ),
          bottomNavigationBar: AppBottomNavigation(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        );
      },
    );
  }

  List<Widget> _getScreens(bool isShopOwner) {
    if (isShopOwner) {
      return const [
        ShopOwnerDashboard(),
        ProductsScreen(),
        VendorOrdersScreen(),
        ShopSettingsScreen(),
        ProfileScreen(),
      ];
    } else {
      return const [
        ConsumerHomeScreen(),
        ShopsScreen(),
        CartScreen(),
        ComplaintsScreen(),
        ProfileScreen(),
      ];
    }
  }
}
