import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../models/shop.dart';
import '../models/cart_item.dart';
import '../models/location.dart';
import '../services/storage_service.dart';

class AppProvider with ChangeNotifier {
  // Auth state
  bool _isAuthenticated = false;
  User? _user;
  UserRole _activeRole = UserRole.consumer;
  Shop? _myShop;
  Location? _currentLocation;

  // Cart state
  String? _cartShopId;
  String? _cartShopName;
  final List<CartItem> _cartItems = [];

  // Getters
  bool get isAuthenticated => _isAuthenticated;
  User? get user => _user;
  UserRole get activeRole => _activeRole;
  Shop? get myShop => _myShop;
  Location? get currentLocation => _currentLocation;
  String? get cartShopId => _cartShopId;
  String? get cartShopName => _cartShopName;
  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  int get cartItemCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  AppProvider() {
    _loadPersistedData();
  }

  Future<void> _loadPersistedData() async {
    try {
      final isAuth = await StorageService.getString('isAuthenticated');
      if (isAuth == 'true') {
        _isAuthenticated = true;
      }

      final userData = await StorageService.getMap('user');
      if (userData != null) {
        _user = User.fromJson(userData);
      }

      final roleStr = await StorageService.getString('activeRole');
      if (roleStr != null) {
        _activeRole = UserRole.values.firstWhere(
          (r) => r.name == roleStr,
          orElse: () => UserRole.consumer,
        );
      }

      final shopData = await StorageService.getMap('myShop');
      if (shopData != null) {
        _myShop = Shop.fromJson(shopData);
      }

      notifyListeners();
    } catch (e) {
      debugPrint('Error loading persisted data: $e');
    }
  }

  Future<void> _persistData() async {
    try {
      await StorageService.saveString('isAuthenticated', _isAuthenticated.toString());
      if (_user != null) {
        await StorageService.saveMap('user', _user!.toJson());
      }
      await StorageService.saveString('activeRole', _activeRole.name);
      if (_myShop != null) {
        await StorageService.saveMap('myShop', _myShop!.toJson());
      }
    } catch (e) {
      debugPrint('Error persisting data: $e');
    }
  }

  // User actions
  void setUser(User? user) {
    _user = user;
    notifyListeners();
    _persistData();
  }

  void setActiveRole(UserRole role) {
    _activeRole = role;
    notifyListeners();
    _persistData();
  }

  void setMyShop(Shop? shop) {
    _myShop = shop;
    notifyListeners();
    _persistData();
  }

  void setCurrentLocation(Location? location) {
    _currentLocation = location;
    notifyListeners();
  }

  // Auth actions
  void login(User user) {
    _isAuthenticated = true;
    _user = user;
    _activeRole = user.roles.contains(UserRole.consumer)
        ? UserRole.consumer
        : UserRole.shopOwner;
    notifyListeners();
    _persistData();
  }

  Future<void> logout() async {
    _isAuthenticated = false;
    _user = null;
    _activeRole = UserRole.consumer;
    _myShop = null;
    _cartShopId = null;
    _cartShopName = null;
    _cartItems.clear();
    notifyListeners();
    await StorageService.clear();
  }

  // Cart actions
  void addToCart(String shopId, String shopName, CartItem item) {
    // If cart has items from different shop, clear it first
    if (_cartShopId != null && _cartShopId != shopId) {
      _cartShopId = shopId;
      _cartShopName = shopName;
      _cartItems.clear();
      _cartItems.add(item);
      notifyListeners();
      return;
    }

    // Check if item already exists
    final existingIndex = _cartItems.indexWhere(
      (i) => i.productId == item.productId,
    );

    if (existingIndex >= 0) {
      final existingItem = _cartItems[existingIndex];
      _cartItems[existingIndex] = existingItem.copyWith(
        quantity: existingItem.quantity + item.quantity,
      );
    } else {
      _cartShopId = shopId;
      _cartShopName = shopName;
      _cartItems.add(item);
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.productId == productId);

    if (_cartItems.isEmpty) {
      _cartShopId = null;
      _cartShopName = null;
    }
    notifyListeners();
  }

  void updateCartItemQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }

    final index = _cartItems.indexWhere((item) => item.productId == productId);
    if (index >= 0) {
      final item = _cartItems[index];
      _cartItems[index] = item.copyWith(quantity: quantity);
      notifyListeners();
    }
  }

  void clearCart() {
    _cartShopId = null;
    _cartShopName = null;
    _cartItems.clear();
    notifyListeners();
  }
}
