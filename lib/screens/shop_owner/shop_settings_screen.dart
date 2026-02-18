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
          const SnackBar(
            content: Text('Settings saved'),
            backgroundColor: Color(0xFF1976D2),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  // ─── Individual day hours editing ─────────────────────────────────

  TimeOfDay _parseTime(String time) {
    final parts = time.split(':');
    return TimeOfDay(
      hour: int.tryParse(parts[0]) ?? 8,
      minute: int.tryParse(parts.length > 1 ? parts[1] : '0') ?? 0,
    );
  }

  void _editDayHours(String dayKey, Shop shop, AppProvider provider) {
    final hours = shop.businessHours[dayKey] ??
        BusinessHours(open: '08:00', close: '20:00', isClosed: false);
    bool isClosed = hours.isClosed;
    TimeOfDay openTime = _parseTime(hours.open);
    TimeOfDay closeTime = _parseTime(hours.close);

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20)),
          title: Text('Edit ${_dayLabel(dayKey)} Hours'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                title: const Text('Closed'),
                value: isClosed,
                activeColor: const Color(0xFF1976D2),
                onChanged: (v) => setDialogState(() => isClosed = v),
              ),
              if (!isClosed) ...[
                const SizedBox(height: 12),
                ListTile(
                  title: const Text('Opening Time'),
                  trailing: Text(
                    openTime.format(ctx),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  onTap: () async {
                    final picked = await showTimePicker(
                        context: ctx, initialTime: openTime);
                    if (picked != null) {
                      setDialogState(() => openTime = picked);
                    }
                  },
                ),
                ListTile(
                  title: const Text('Closing Time'),
                  trailing: Text(
                    closeTime.format(ctx),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  onTap: () async {
                    final picked = await showTimePicker(
                        context: ctx, initialTime: closeTime);
                    if (picked != null) {
                      setDialogState(() => closeTime = picked);
                    }
                  },
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final newHours =
                    Map<String, BusinessHours>.from(shop.businessHours);
                newHours[dayKey] = BusinessHours(
                  open:
                      '${openTime.hour.toString().padLeft(2, '0')}:${openTime.minute.toString().padLeft(2, '0')}',
                  close:
                      '${closeTime.hour.toString().padLeft(2, '0')}:${closeTime.minute.toString().padLeft(2, '0')}',
                  isClosed: isClosed,
                );
                provider.setMyShop(
                    shop.copyWith(businessHours: newHours));
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content:
                        Text('${_dayLabel(dayKey)} hours updated'),
                    backgroundColor: const Color(0xFF1976D2),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1976D2),
                foregroundColor: Colors.white,
              ),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Edit ALL business hours at once ──────────────────────────────

  void _editAllBusinessHours(Shop shop, AppProvider provider) {
    TimeOfDay openTime = const TimeOfDay(hour: 8, minute: 0);
    TimeOfDay closeTime = const TimeOfDay(hour: 20, minute: 0);
    final closedDays = <String, bool>{
      for (final d in _dayKeys) d: shop.businessHours[d]?.isClosed ?? false,
    };

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20)),
          title: const Text('Edit All Hours'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Set hours for all days',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 16),
                ListTile(
                  title: const Text('Opening Time'),
                  trailing: Text(
                    openTime.format(ctx),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  onTap: () async {
                    final picked = await showTimePicker(
                        context: ctx, initialTime: openTime);
                    if (picked != null) {
                      setDialogState(() => openTime = picked);
                    }
                  },
                ),
                ListTile(
                  title: const Text('Closing Time'),
                  trailing: Text(
                    closeTime.format(ctx),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  onTap: () async {
                    final picked = await showTimePicker(
                        context: ctx, initialTime: closeTime);
                    if (picked != null) {
                      setDialogState(() => closeTime = picked);
                    }
                  },
                ),
                const SizedBox(height: 16),
                const Text(
                  'Mark closed days',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                ...(_dayKeys.map((d) => SwitchListTile(
                      dense: true,
                      title: Text(_dayLabel(d)),
                      value: closedDays[d] ?? false,
                      activeColor: const Color(0xFF1976D2),
                      onChanged: (v) =>
                          setDialogState(() => closedDays[d] = v),
                    ))),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final openStr =
                    '${openTime.hour.toString().padLeft(2, '0')}:${openTime.minute.toString().padLeft(2, '0')}';
                final closeStr =
                    '${closeTime.hour.toString().padLeft(2, '0')}:${closeTime.minute.toString().padLeft(2, '0')}';
                final newHours = <String, BusinessHours>{
                  for (final d in _dayKeys)
                    d: BusinessHours(
                      open: openStr,
                      close: closeStr,
                      isClosed: closedDays[d] ?? false,
                    ),
                };
                provider.setMyShop(
                    shop.copyWith(businessHours: newHours));
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('All business hours updated'),
                    backgroundColor: Color(0xFF1976D2),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1976D2),
                foregroundColor: Colors.white,
              ),
              child: const Text('Apply to All'),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Edit address ─────────────────────────────────────────────────

  void _editAddress(Shop shop, AppProvider provider) {
    final controller = TextEditingController(text: shop.address);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)),
        title: const Text('Edit Address'),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Enter shop address',
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF1976D2)),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newAddress = controller.text.trim();
              if (newAddress.isNotEmpty) {
                provider
                    .setMyShop(shop.copyWith(address: newAddress));
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Address updated'),
                    backgroundColor: Color(0xFF1976D2),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1976D2),
              foregroundColor: Colors.white,
            ),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // ─── Edit delivery setting ────────────────────────────────────────

  void _editDeliverySetting({
    required String label,
    required String currentValue,
    required Shop shop,
    required AppProvider provider,
    required Shop Function(String value) buildUpdatedShop,
    bool isToggle = false,
    bool currentToggle = false,
    String suffix = '',
  }) {
    if (isToggle) {
      // Toggle delivery on/off
      bool toggled = currentToggle;
      showDialog(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setDialogState) => AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
            title: Text('Edit $label'),
            content: SwitchListTile(
              title: Text(toggled ? 'Available' : 'Unavailable'),
              value: toggled,
              activeColor: const Color(0xFF1976D2),
              onChanged: (v) => setDialogState(() => toggled = v),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  provider.setMyShop(shop.copyWith(
                      deliveryAvailable: toggled));
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$label updated'),
                      backgroundColor: const Color(0xFF1976D2),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  foregroundColor: Colors.white,
                ),
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      );
    } else {
      // Number input
      final controller = TextEditingController(text: currentValue);
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20)),
          title: Text('Edit $label'),
          content: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(
                decimal: true),
            decoration: InputDecoration(
              hintText: 'Enter value',
              suffixText: suffix,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12)),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                    const BorderSide(color: Color(0xFF1976D2)),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final text = controller.text.trim();
                if (text.isNotEmpty) {
                  provider.setMyShop(buildUpdatedShop(text));
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$label updated'),
                      backgroundColor: const Color(0xFF1976D2),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1976D2),
                foregroundColor: Colors.white,
              ),
              child: const Text('Save'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        top: false,
        child: Consumer<AppProvider>(
          builder: (context, provider, _) {
            final shop = _effectiveShop(provider.myShop);
            final user = provider.user;
            final phone = user?.phone ?? '---';

            return Column(
              children: [
                _buildGradientHeader(shop, provider),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildShopStatusCard(shop, provider),
                        const SizedBox(height: 24),
                        const Text(
                          'Shop Information',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildShopInfoCard(shop, phone, provider),
                        const SizedBox(height: 24),
                        _buildBusinessHoursHeader(shop, provider),
                        const SizedBox(height: 16),
                        _buildBusinessHoursCard(shop, provider),

                        const SizedBox(height: 24),
                        _buildDeliverySettingsCard(shop, provider),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildGradientHeader(Shop shop, AppProvider provider) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1976D2), Color(0xFF1565C0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 16,
          left: 20,
          right: 20,
          bottom: 24,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Settings',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Manage your shop preferences',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: _isSaving
                  ? null
                  : () => _onSave(shop, shop.isOpen, provider),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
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
                              Color(0xFF1976D2)),
                        ),
                      )
                    else
                      const Icon(Icons.save_rounded,
                          color: Color(0xFF1976D2), size: 18),
                    const SizedBox(width: 6),
                    Text(
                      _isSaving ? 'Saving...' : 'Save',
                      style: const TextStyle(
                        color: Color(0xFF1976D2),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShopStatusCard(Shop shop, AppProvider provider) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: shop.isOpen
                  ? const Color(0xFF1976D2).withOpacity(0.1)
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.store_rounded,
              color: shop.isOpen ? const Color(0xFF1976D2) : Colors.grey[400],
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Shop Status',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 8,
                      color: shop.isOpen
                          ? const Color(0xFF1976D2)
                          : Colors.grey[400],
                    ),
                    const SizedBox(width: 6),
                    Text(
                      shop.isOpen ? 'Currently Open' : 'Currently Closed',
                      style: TextStyle(
                        fontSize: 14,
                        color: shop.isOpen
                            ? const Color(0xFF1976D2)
                            : Colors.grey[500],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Switch(
            value: shop.isOpen,
            onChanged: (value) {
              provider.setMyShop(shop.copyWith(isOpen: value));
            },
            activeColor: const Color(0xFF1976D2),
            activeTrackColor: const Color(0xFF1976D2).withOpacity(0.4),
          ),
        ],
      ),
    );
  }

  Widget _buildShopInfoCard(Shop shop, String phone, AppProvider provider) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildInfoRow(Icons.store_rounded, 'Shop Name', shop.shopName),
          Divider(
              height: 1,
              indent: 60,
              color: Colors.grey[100]),
          _buildInfoRow(
              Icons.location_on_rounded, 'Address', shop.address,
              trailing: true,
              onTap: () => _editAddress(shop, provider)),
          Divider(
              height: 1,
              indent: 60,
              color: Colors.grey[100]),
          _buildInfoRow(Icons.phone_rounded, 'Phone', phone),
          Divider(
              height: 1,
              indent: 60,
              color: Colors.grey[100]),
          _buildInfoRow(
              Icons.category_rounded, 'Category', shop.category),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value,
      {bool trailing = false, VoidCallback? onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap ?? (trailing ? () {} : null),
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF1976D2).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: const Color(0xFF1976D2)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              if (trailing)
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Colors.grey[400],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBusinessHoursHeader(Shop shop, AppProvider provider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Business Hours',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        TextButton(
          onPressed: () => _editAllBusinessHours(shop, provider),
          child: const Text(
            'Edit All',
            style: TextStyle(
              color: Color(0xFF1976D2),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBusinessHoursCard(Shop shop, AppProvider provider) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _dayKeys.length,
        separatorBuilder: (_, __) => Divider(
          height: 1,
          indent: 16,
          endIndent: 16,
          color: Colors.grey[100],
        ),
        itemBuilder: (context, index) {
          final key = _dayKeys[index];
          final hours = shop.businessHours[key];
          final isClosed = hours?.isClosed == true;
          final text = isClosed ? 'Closed' : '${hours?.open ?? '—'} - ${hours?.close ?? '—'}';

          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _editDayHours(key, shop, provider),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isClosed
                            ? Colors.grey[300]
                            : const Color(0xFF1976D2),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _dayLabel(key),
                        style: const TextStyle(
                          fontSize: 15,
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      text,
                      style: TextStyle(
                        fontSize: 14,
                        color: isClosed
                            ? Colors.grey[400]
                            : Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 20,
                      color: Colors.grey[400],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDeliverySettingsCard(Shop shop, AppProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Delivery Settings',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildDeliveryRow(
                Icons.delivery_dining_rounded,
                'Delivery',
                shop.deliveryAvailable ? 'Available' : 'Unavailable',
                shop.deliveryAvailable
                    ? const Color(0xFF1976D2)
                    : Colors.grey,
                onTap: () => _editDeliverySetting(
                  label: 'Delivery',
                  currentValue: '',
                  shop: shop,
                  provider: provider,
                  buildUpdatedShop: (_) => shop,
                  isToggle: true,
                  currentToggle: shop.deliveryAvailable,
                ),
              ),
              Divider(height: 1, indent: 60, color: Colors.grey[100]),
              _buildDeliveryRow(
                Icons.radar_rounded,
                'Delivery Radius',
                '${shop.deliveryRadius.toStringAsFixed(0)} km',
                const Color(0xFF1976D2),
                onTap: () => _editDeliverySetting(
                  label: 'Delivery Radius',
                  currentValue: shop.deliveryRadius.toStringAsFixed(0),
                  shop: shop,
                  provider: provider,
                  suffix: 'km',
                  buildUpdatedShop: (val) => shop.copyWith(
                    deliveryRadius: double.tryParse(val) ?? shop.deliveryRadius,
                  ),
                ),
              ),
              Divider(height: 1, indent: 60, color: Colors.grey[100]),
              _buildDeliveryRow(
                Icons.payments_rounded,
                'Base Charge',
                'Rs. ${shop.baseDeliveryCharge.toStringAsFixed(0)}',
                const Color(0xFF1976D2),
                onTap: () => _editDeliverySetting(
                  label: 'Base Delivery Charge',
                  currentValue: shop.baseDeliveryCharge.toStringAsFixed(0),
                  shop: shop,
                  provider: provider,
                  suffix: 'Rs.',
                  buildUpdatedShop: (val) => shop.copyWith(
                    baseDeliveryCharge: double.tryParse(val) ?? shop.baseDeliveryCharge,
                  ),
                ),
              ),
              Divider(height: 1, indent: 60, color: Colors.grey[100]),
              _buildDeliveryRow(
                Icons.shopping_cart_rounded,
                'Min. Order',
                'Rs. ${shop.minOrderAmount.toStringAsFixed(0)}',
                const Color(0xFF1976D2),
                onTap: () => _editDeliverySetting(
                  label: 'Minimum Order Amount',
                  currentValue: shop.minOrderAmount.toStringAsFixed(0),
                  shop: shop,
                  provider: provider,
                  suffix: 'Rs.',
                  buildUpdatedShop: (val) => shop.copyWith(
                    minOrderAmount: double.tryParse(val) ?? shop.minOrderAmount,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDeliveryRow(
      IconData icon, String label, String value, Color color,
      {VoidCallback? onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: color),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 15,
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (onTap != null) ...[
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: Colors.grey[400],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
