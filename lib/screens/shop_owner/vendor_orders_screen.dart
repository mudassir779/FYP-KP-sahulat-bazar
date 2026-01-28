import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/theme.dart';
import '../../models/order.dart';
import '../../providers/app_provider.dart';
import '../../services/mock_data_service.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';

enum OrderTab { newOrders, preparing, completed, cancelled }

class VendorOrdersScreen extends StatefulWidget {
  const VendorOrdersScreen({super.key});

  @override
  State<VendorOrdersScreen> createState() => _VendorOrdersScreenState();
}

class _VendorOrdersScreenState extends State<VendorOrdersScreen> {
  OrderTab _selectedTab = OrderTab.newOrders;

  static const List<OrderTab> _tabs = [
    OrderTab.newOrders,
    OrderTab.preparing,
    OrderTab.completed,
    OrderTab.cancelled,
  ];

  bool _statusMatchesTab(OrderStatus status) {
    switch (_selectedTab) {
      case OrderTab.newOrders:
        return status == OrderStatus.placed || status == OrderStatus.confirmed;
      case OrderTab.preparing:
        return status == OrderStatus.preparing ||
            status == OrderStatus.outForDelivery;
      case OrderTab.completed:
        return status == OrderStatus.delivered;
      case OrderTab.cancelled:
        return status == OrderStatus.cancelled;
    }
  }

  int _countForTab(OrderTab tab, List<Order> orders) {
    switch (tab) {
      case OrderTab.newOrders:
        return orders
            .where((o) =>
                o.status == OrderStatus.placed ||
                o.status == OrderStatus.confirmed)
            .length;
      case OrderTab.preparing:
        return orders
            .where((o) =>
                o.status == OrderStatus.preparing ||
                o.status == OrderStatus.outForDelivery)
            .length;
      case OrderTab.completed:
        return orders.where((o) => o.status == OrderStatus.delivered).length;
      case OrderTab.cancelled:
        return orders.where((o) => o.status == OrderStatus.cancelled).length;
    }
  }

  String _emptyTitle() {
    switch (_selectedTab) {
      case OrderTab.newOrders:
        return 'No new orders';
      case OrderTab.preparing:
        return 'No orders preparing';
      case OrderTab.completed:
        return 'No completed orders';
      case OrderTab.cancelled:
        return 'No cancelled orders';
    }
  }

  String _emptySubtitle() {
    switch (_selectedTab) {
      case OrderTab.newOrders:
        return 'New orders will appear here';
      case OrderTab.preparing:
        return 'Orders in progress will show here';
      case OrderTab.completed:
        return 'Delivered orders will appear here';
      case OrderTab.cancelled:
        return 'Cancelled orders will show here';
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
          'Orders',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: AppConstants.fontSizeXL,
            fontWeight: FontWeight.bold,
          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, _) {
          final shopId = provider.myShop?.id ?? 'shop1';
          final orders = MockDataService.getVendorOrders(shopId);
          final filtered =
              orders.where((o) => _statusMatchesTab(o.status)).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTabs(orders),
              Expanded(
                child: filtered.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.all(AppConstants.spacingMD),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) =>
                            _buildOrderCard(filtered[index]),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTabs(List<Order> orders) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingMD),
      child: Column(
        children: [
          Row(
            children: _tabs.map((tab) => _buildTab(tab, orders)).toList(),
          ),
          const SizedBox(height: 2),
          Row(
            children: List.generate(_tabs.length, (index) {
              final isSelected = _tabs[index] == _selectedTab;
              return Expanded(
                child: Container(
                  height: 3,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.secondary
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(OrderTab tab, List<Order> orders) {
    final isSelected = _selectedTab == tab;
    final count = _countForTab(tab, orders);
    final label = _tabLabel(tab);

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => setState(() => _selectedTab = tab),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppConstants.spacingSM,
              horizontal: 2,
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeSM,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected
                          ? AppColors.secondary
                          : AppColors.textSecondary,
                    ),
                  ),
                  if (count > 0) ...[
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.secondary.withValues(alpha: 0.2)
                            : AppColors.textSecondary.withValues(alpha: 0.2),
                        borderRadius:
                            BorderRadius.circular(AppConstants.radiusFull),
                      ),
                      child: Text(
                        '$count',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? AppColors.secondary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _tabLabel(OrderTab tab) {
    switch (tab) {
      case OrderTab.newOrders:
        return 'New';
      case OrderTab.preparing:
        return 'Preparing';
      case OrderTab.completed:
        return 'Completed';
      case OrderTab.cancelled:
        return 'Cancelled';
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingXL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 80,
              color: AppColors.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppConstants.spacingLG),
            Text(
              _emptyTitle(),
              style: const TextStyle(
                fontSize: AppConstants.fontSizeLG,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.spacingSM),
            Text(
              _emptySubtitle(),
              style: TextStyle(
                fontSize: AppConstants.fontSizeMD,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderCard(Order order) {
    final itemSummary = order.items.length == 1
        ? order.items.first.productName
        : '${order.items.first.productName} +${order.items.length - 1} more';

    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingMD),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Order ${order.id} — detail coming soon'),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          borderRadius: BorderRadius.circular(AppConstants.radiusMD),
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spacingMD),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        order.customerName,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: AppConstants.fontSizeMD,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    _statusChip(order.status),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  order.id,
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeSM,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingSM),
                Text(
                  itemSummary,
                  style: const TextStyle(
                    fontSize: AppConstants.fontSizeMD,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Rs. ${order.totalAmount.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: AppConstants.fontSizeMD,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      formatTime(order.orderDate),
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeSM,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statusChip(OrderStatus status) {
    final (label, color) = _statusLabelAndColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingSM,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppConstants.radiusFull),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: AppConstants.fontSizeXS,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  (String, Color) _statusLabelAndColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.placed:
      case OrderStatus.confirmed:
        return ('New', AppColors.secondary);
      case OrderStatus.preparing:
      case OrderStatus.outForDelivery:
        return ('Preparing', AppColors.info);
      case OrderStatus.delivered:
        return ('Completed', AppColors.primary);
      case OrderStatus.cancelled:
        return ('Cancelled', AppColors.error);
    }
  }
}
