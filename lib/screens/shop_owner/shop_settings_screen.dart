import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/theme.dart';
import '../../models/location.dart';
import '../../models/shop.dart';
import '../../providers/app_provider.dart';
import '../../services/mock_data_service.dart';
import '../../utils/constants.dart';

class ShopSettingsScreen extends StatefulWidget {
  const ShopSettingsScreen({super.key});

  @override
  State<ShopSettingsScreen> createState() => _ShopSettingsScreenState();
}

class _ShopSettingsScreenState extends State<ShopSettingsScreen> {
  static const List<String> _dayKeys = [
    'monday',
    'tuesday',
    'wednesday',
    'thursday',
    'friday',
    'saturday',
    'sunday',
  ];

  bool _isSaving = false;

  String _dayLabel(String key) {
    if (key.isEmpty) return key;
    return key[0].toUpperCase() + key.substring(1);
  }

  Shop _effectiveShop(Shop? myShop) {
    if (myShop != null) return myShop;
    final list = MockDataService.getShops();
    return list.isNotEmpty ? list.first : _placeholderShop();
  }

  Shop _placeholderShop() {
    return Shop(
      id: '',
      ownerId: '',
      shopName: 'My Shop',
      licenseNumber: '',
      category: 'General Store',
      address: 'Add address',
      location: Location(lat: 0, lng: 0),
      deliveryRadius: 5,
      baseDeliveryCharge: 50,
      perKmCharge: 15,
      minOrderAmount: 200,
      isVerified: false,
      rating: 0,
      reviewCount: 0,
      imageUrl: '',
      isOpen: true,
      deliveryAvailable: true,
      businessHours: {
        for (final d in _dayKeys)
          d: BusinessHours(open: '08:00', close: '20:00', isClosed: false),
      },
    );
  }

  Future<void> _onSave(Shop shop, bool isOpen, AppProvider provider) async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    try {
      final updated = shop.copyWith(isOpen: isOpen);
      provider.setMyShop(updated);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Settings saved'),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Shop Settings',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        automaticallyImplyLeading: false,
        actions: [
          Consumer<AppProvider>(
            builder: (context, provider, _) {
              final shop = _effectiveShop(provider.myShop);
              return Padding(
                padding: const EdgeInsets.only(right: AppConstants.spacingMD),
                child: Material(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(AppConstants.radiusSM),
                  child: InkWell(
                    onTap: _isSaving
                        ? null
                        : () => _onSave(shop, shop.isOpen, provider),
                    borderRadius: BorderRadius.circular(AppConstants.radiusSM),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.spacingMD,
                        vertical: AppConstants.spacingSM,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_isSaving)
                            const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          else
                            const Icon(
                              Icons.save_rounded,
                              color: Colors.white,
                              size: AppConstants.iconMD,
                            ),
                          const SizedBox(width: AppConstants.spacingSM),
                          Text(
                            _isSaving ? 'Saving...' : 'Save',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: AppConstants.fontSizeMD,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, _) {
          final shop = _effectiveShop(provider.myShop);
          final user = provider.user;
          final phone = user?.phone ?? '—';

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.spacingMD),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildShopStatusCard(shop, provider),
                const SizedBox(height: AppConstants.spacingLG),
                _buildSectionTitle('Shop Information'),
                const SizedBox(height: AppConstants.spacingSM),
                _buildShopInfoCard(shop, phone),
                const SizedBox(height: AppConstants.spacingLG),
                _buildBusinessHoursHeader(),
                const SizedBox(height: AppConstants.spacingSM),
                _buildBusinessHoursCard(shop),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildShopStatusCard(Shop shop, AppProvider provider) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(AppConstants.radiusMD),
      elevation: 0,
      shadowColor: Colors.black12,
      child: Container(
        padding: const EdgeInsets.all(AppConstants.spacingMD),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppConstants.radiusMD),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppConstants.spacingSM),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppConstants.radiusSM),
              ),
              child: Icon(
                Icons.store_rounded,
                color: AppColors.primary,
                size: AppConstants.iconXL,
              ),
            ),
            const SizedBox(width: AppConstants.spacingMD),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Shop Status',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: AppConstants.fontSizeMD,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    shop.isOpen ? 'Currently Open' : 'Currently Closed',
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeSM,
                      color: shop.isOpen
                          ? AppColors.primary
                          : AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: shop.isOpen,
              onChanged: (value) {
                provider.setMyShop(shop.copyWith(isOpen: value));
              },
              activeColor: AppColors.primary,
              activeTrackColor: AppColors.primary.withValues(alpha: 0.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: AppConstants.fontSizeLG,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildShopInfoCard(Shop shop, String phone) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(AppConstants.radiusMD),
      elevation: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppConstants.spacingSM),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppConstants.radiusMD),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildInfoRow('Shop Name', shop.shopName, null),
            _buildInfoRow('Address', shop.address, Icons.location_on_rounded),
            _buildInfoRow('Phone Number', phone, null),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData? trailingIcon) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: trailingIcon != null
            ? () {
                // Placeholder: open map or address editor
              }
            : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingMD,
            vertical: AppConstants.spacingMD,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeSM,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: AppConstants.fontSizeMD,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              if (trailingIcon != null)
                Icon(
                  trailingIcon,
                  size: AppConstants.iconMD,
                  color: AppColors.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBusinessHoursHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildSectionTitle('Business Hours'),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Edit all hours — coming soon'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            borderRadius: BorderRadius.circular(AppConstants.radiusSM),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spacingSM,
                vertical: AppConstants.spacingXS,
              ),
              child: Text(
                'Edit All',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: AppConstants.fontSizeMD,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBusinessHoursCard(Shop shop) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(AppConstants.radiusMD),
      elevation: 0,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppConstants.radiusMD),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _dayKeys.length,
          separatorBuilder: (_, __) => Divider(
            height: 1,
            indent: AppConstants.spacingMD,
            endIndent: AppConstants.spacingMD,
            color: AppColors.border,
          ),
          itemBuilder: (context, index) {
            final key = _dayKeys[index];
            final hours = shop.businessHours[key];
            final open = hours?.open ?? '—';
            final close = hours?.close ?? '—';
            final text = hours?.isClosed == true
                ? 'Closed'
                : '$open - $close';

            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Edit $_dayLabel(key) — coming soon'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacingMD,
                    vertical: AppConstants.spacingMD,
                  ),
                  child: Row(
                    children: [
                      Text(
                        _dayLabel(key),
                        style: const TextStyle(
                          fontSize: AppConstants.fontSizeMD,
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        text,
                        style: TextStyle(
                          fontSize: AppConstants.fontSizeMD,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: AppConstants.spacingSM),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: AppConstants.iconLG,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
