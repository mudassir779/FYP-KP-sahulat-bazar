import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../models/shop.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/location.dart';
import '../services/mock_data_service.dart';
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

  // Orders state
  List<Order> _orders = [];
  bool _ordersInitialized = false;

  // Tab navigation
  int? _pendingTabSwitch;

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
  int? get pendingTabSwitch => _pendingTabSwitch;

  AppProvider() {
    _loadPersistedData();
    _initOrders();
  }

  void _initOrders() {
    if (!_ordersInitialized) {
      _orders = MockDataService.getOrders();
      _ordersInitialized = true;
    }
  }

  // Orders getters & actions
  List<Order> get orders => List.unmodifiable(_orders);

  List<Order> getVendorOrders(String shopId) {
    return _orders.where((o) => o.shopId == shopId).toList();
  }

  List<Order> getConsumerOrders(String customerId) {
    return _orders.where((o) => o.customerId == customerId).toList();
  }

  void updateOrderStatus(String orderId, OrderStatus newStatus) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index >= 0) {
      _orders[index] = _orders[index].copyWith(
        status: newStatus,
        confirmedDate: newStatus == OrderStatus.confirmed ? DateTime.now() : null,
        deliveryDate: newStatus == OrderStatus.delivered ? DateTime.now() : null,
      );
      notifyListeners();
    }
  }

  Order createOrderFromCart({
    required String deliveryAddress,
    String specialInstructions = '',
  }) {
    final shopId = _cartShopId ?? 'shop1';
    final shopName = _cartShopName ?? 'Shop';
    final userId = _user?.id ?? 'user1';
    final userName = _user?.name ?? 'Customer';
    final userPhone = _user?.phone ?? '';

    final itemsTotal = _cartItems.fold<double>(0, (sum, item) => sum + item.subtotal);
    const deliveryCharge = 50.0;

    final order = Order(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      customerId: userId,
      customerName: userName,
      customerPhone: userPhone,
      shopId: shopId,
      shopName: shopName,
      items: _cartItems.map((item) => OrderItem(
        productId: item.productId,
        productName: item.productName,
        quantity: item.quantity,
        price: item.price,
        subtotal: item.subtotal,
      )).toList(),
      itemsTotal: itemsTotal,
      deliveryCharge: deliveryCharge,
      totalAmount: itemsTotal + deliveryCharge,
      deliveryAddress: deliveryAddress,
      deliveryLocation: _currentLocation ?? Location(lat: 35.2227, lng: 72.3605),
      distance: 2.5,
      specialInstructions: specialInstructions,
      paymentMethod: 'Cash on Delivery',
      status: OrderStatus.placed,
      orderDate: DateTime.now(),
      estimatedDeliveryTime: '30-45 min',
    );

    _orders.insert(0, order);
    clearCart();
    return order;
  }

  // Tab navigation
  void switchToTab(int index) {
    _pendingTabSwitch = index;
    notifyListeners();
  }

  void consumeTabSwitch() {
    _pendingTabSwitch = null;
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
    if (_cartShopId != null && _cartShopId != shopId) {
      _cartShopId = shopId;
      _cartShopName = shopName;
      _cartItems.clear();
      _cartItems.add(item);
      notifyListeners();
      return;
    }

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
