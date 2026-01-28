import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../app/theme.dart';
import '../../services/mock_data_service.dart';
import '../../widgets/cards/shop_card.dart';
import '../../widgets/inputs/search_bar.dart' as custom;
import '../../widgets/inputs/category_chips.dart';
import '../../models/shop.dart';
import '../../models/location.dart';

enum ViewMode { list, map }
enum SortOption { distance, rating, name }

class ShopsScreen extends StatefulWidget {
  const ShopsScreen({super.key});

  @override
  State<ShopsScreen> createState() => _ShopsScreenState();
}

class _ShopsScreenState extends State<ShopsScreen> {
  ViewMode _viewMode = ViewMode.list;
  String _searchQuery = '';
  String _selectedCategory = 'All';
  SortOption _sortBy = SortOption.name;

  // Default location (Mingora, Swat)
  final Location _userLocation = Location(lat: 35.2227, lng: 72.3605);

  double _calculateDistance(Location shopLocation) {
    // Simple distance calculation (Haversine formula)
    const double earthRadius = 6371; // km
    final double dLat = (shopLocation.lat - _userLocation.lat) * math.pi / 180;
    final double dLon = (shopLocation.lng - _userLocation.lng) * math.pi / 180;
    final double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_userLocation.lat * math.pi / 180) *
            math.cos(shopLocation.lat * math.pi / 180) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return (earthRadius * c * 10).round() / 10;
  }

  List<Shop> get _filteredShops {
    var shops = MockDataService.getShops();

    // Filter by search
    if (_searchQuery.isNotEmpty) {
      shops = shops.where((shop) {
        return shop.shopName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            shop.address.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Filter by category
    if (_selectedCategory != 'All') {
      shops = shops.where((shop) => shop.category == _selectedCategory).toList();
    }

    // Sort
    shops.sort((a, b) {
      switch (_sortBy) {
        case SortOption.distance:
          final distA = _calculateDistance(a.location);
          final distB = _calculateDistance(b.location);
          return distA.compareTo(distB);
        case SortOption.rating:
          return b.rating.compareTo(a.rating);
        case SortOption.name:
          return a.shopName.compareTo(b.shopName);
      }
    });

    return shops;
  }

  List<String> get _categories {
    return ['All', ...MockDataService.shopCategories];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),
            // Search and Filters
            _buildSearchAndFilters(),
            // Category Filter
            _buildCategoryFilter(),
            // Content
            Expanded(
              child: _viewMode == ViewMode.list
                  ? _buildListView()
                  : _buildMapView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
            onPressed: () => Navigator.of(context).pop(),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Nearby Shops',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      LucideIcons.mapPin,
                      size: 12,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Showing shops near Mingora',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        children: [
          // Search Bar
          custom.SearchBar(
            value: _searchQuery,
            onChanged: (value) => setState(() => _searchQuery = value),
            placeholder: 'Search shops or products...',
          ),
          const SizedBox(height: 12),
          // View Toggle and Sort
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // View Toggle
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    _buildViewToggleButton(
                      icon: Icons.list,
                      label: 'List',
                      isSelected: _viewMode == ViewMode.list,
                      onTap: () => setState(() => _viewMode = ViewMode.list),
                    ),
                    const SizedBox(width: 4),
                    _buildViewToggleButton(
                      icon: Icons.map,
                      label: 'Map',
                      isSelected: _viewMode == ViewMode.map,
                      onTap: () => setState(() => _viewMode = ViewMode.map),
                    ),
                  ],
                ),
              ),
              // Sort Button
              Row(
                children: [
                  Text(
                    'Sort:',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        switch (_sortBy) {
                          case SortOption.name:
                            _sortBy = SortOption.distance;
                            break;
                          case SortOption.distance:
                            _sortBy = SortOption.rating;
                            break;
                          case SortOption.rating:
                            _sortBy = SortOption.name;
                            break;
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.sort,
                            size: 16,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _sortBy.name[0].toUpperCase() + _sortBy.name.substring(1),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildViewToggleButton({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: CategoryChips(
        categories: _categories,
        selectedCategory: _selectedCategory,
        onSelectCategory: (category) {
          setState(() => _selectedCategory = category);
        },
      ),
    );
  }

  Widget _buildListView() {
    final shops = _filteredShops;

    if (shops.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.mapPin,
              size: 64,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 16),
            Text(
              'No shops found',
              style: TextStyle(
                fontSize: 18,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your filters',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: shops.length,
      itemBuilder: (context, index) {
        final shop = shops[index];
        final distance = _calculateDistance(shop.location);
        return ShopCard(
          shop: shop,
          distance: distance,
          onPress: () {
            // Navigate to shop detail
          },
        );
      },
    );
  }

  Widget _buildMapView() {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.map,
              size: 64,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 16),
            const Text(
              'Map View',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Map integration requires Google Maps API setup.\nPlease use the list view for now.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() => _viewMode = ViewMode.list);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Switch to List View',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
