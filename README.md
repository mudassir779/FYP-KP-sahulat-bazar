# KP Sahulat Bazaar - Flutter App

Flutter conversion of the React Native/Expo KP Sahulat Bazaar application with the same design and features.

## ✅ Completed Features

### Project Setup
- ✅ Flutter project created with all dependencies
- ✅ Theme and color scheme matching original design
- ✅ Constants for spacing, sizes, and styling

### Data Models
- ✅ User, Shop, Product, Order, Complaint, CartItem models
- ✅ GovernmentPrice, Location models
- ✅ All TypeScript interfaces converted to Dart classes

### State Management
- ✅ AppProvider with Provider pattern
- ✅ Persistence with SharedPreferences
- ✅ Role-based state management (Consumer/Shop Owner)
- ✅ Cart management

### UI Components
- ✅ PriceCard - Display government prices with change indicators
- ✅ ShopCard - Shop listings with ratings and delivery info
- ✅ SearchBar - Custom search input
- ✅ StatusBadge - Order and complaint status badges
- ✅ CategoryChips - Horizontal scrolling category selector
- ✅ ActionButtons - StatCard and QuickActionButton widgets

### Screens
- ✅ ConsumerHomeScreen - Main consumer screen with:
  - Banner carousel
  - Stats cards
  - Price list with search and filtering
  - Category chips
  - Quick actions
- ✅ ShopOwnerDashboard - Shop owner dashboard with:
  - Welcome banner
  - Stats grid (orders, sales, products)
  - Pending orders list
  - Quick actions
- ✅ ShopsScreen - Shop discovery
- ✅ CartScreen - Shopping cart with quantity controls
- ✅ ComplaintsScreen - My complaints
- ✅ ProfileScreen - User profile with role switching
- ✅ ProductsScreen - Product management (Shop Owner)
- ✅ VendorOrdersScreen - Order management (Shop Owner)
- ✅ ShopSettingsScreen - Shop settings

### Navigation
- ✅ Role-based bottom navigation
- ✅ Dynamic tabs based on user role
- ✅ Consumer tabs: Home, Shops, Cart, Complaints, Profile
- ✅ Shop Owner tabs: Dashboard, Products, Orders, Settings, Profile

### Services
- ✅ MockDataService - Mock data for development
- ✅ StorageService - Local storage wrapper
- ✅ Helper functions (formatTime, formatDate)

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── app/
│   ├── app.dart                # MaterialApp setup
│   ├── theme.dart              # Color scheme & theme
│   ├── routes.dart             # Route configuration
│   └── main_navigation.dart    # Main navigation wrapper
├── screens/
│   ├── consumer/
│   │   └── consumer_home_screen.dart
│   ├── shop_owner/
│   │   ├── shop_owner_dashboard.dart
│   │   ├── products_screen.dart
│   │   ├── vendor_orders_screen.dart
│   │   └── shop_settings_screen.dart
│   └── shared/
│       ├── shops_screen.dart
│       ├── cart_screen.dart
│       ├── complaints_screen.dart
│       └── profile_screen.dart
├── widgets/
│   ├── cards/
│   │   ├── price_card.dart
│   │   └── shop_card.dart
│   ├── buttons/
│   │   └── action_buttons.dart
│   ├── inputs/
│   │   ├── search_bar.dart
│   │   └── category_chips.dart
│   ├── badges/
│   │   └── status_badge.dart
│   └── bottom_navigation.dart
├── models/                      # Data models
├── providers/                   # State management
│   └── app_provider.dart
├── services/                    # Business logic
│   ├── mock_data_service.dart
│   └── storage_service.dart
└── utils/                       # Utilities
    ├── constants.dart
    └── helpers.dart
```

## Running the App

```bash
cd kp_sahulat_bazaar
flutter pub get
flutter run
```

## Dependencies

- `provider: ^6.1.2` - State management
- `go_router: ^14.2.7` - Navigation (configured but using IndexedStack for now)
- `shared_preferences: ^2.3.3` - Local storage
- `cached_network_image: ^3.4.1` - Image loading
- `lucide_icons_flutter: ^3.1.9` - Icons
- `intl: ^0.19.0` - Date/time formatting
- `uuid: ^4.5.1` - UUID generation

## Color Scheme

- **Primary (Green)**: `#4CAF50` - Consumer mode, success states
- **Secondary (Orange)**: `#FF9800` - Shop Owner mode, CTAs
- **Error (Red)**: `#F44336` - Complaints, warnings
- **Info (Blue)**: `#2196F3` - Under review states
- **Warning (Yellow)**: `#FFC107` - Pending states

## Key Features

### Role Switching
Users can switch between Consumer and Shop Owner modes from the profile screen. The bottom navigation and available features change based on the active role.

### State Persistence
User data, active role, and shop information are persisted using SharedPreferences.

### Design Consistency
All screens maintain the same design language and color scheme as the original React Native app.

## Next Steps (Optional Enhancements)

- Add more mock data to MockDataService
- Implement shop detail screen
- Add file complaint screen with camera integration
- Implement checkout flow
- Add order detail screens
- Enhance animations and transitions
- Add pull-to-refresh to all screens
- Implement search functionality across screens

## Notes

- All data is currently mocked for demonstration
- Navigation uses IndexedStack for simple tab switching (can be upgraded to go_router later)
- Icons use a mix of Lucide icons and Material icons based on availability
