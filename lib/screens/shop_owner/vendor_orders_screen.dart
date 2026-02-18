import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/theme.dart';
import '../../models/order.dart';
import '../../providers/app_provider.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';

enum OrderTab { newOrders, preparing, completed, cancelled }

enum _SortMode { newestFirst, oldestFirst, highestAmount, lowestAmount }

class VendorOrdersScreen extends StatefulWidget {
  const VendorOrdersScreen({super.key});

  @override
  State<VendorOrdersScreen> createState() => _VendorOrdersScreenState();
}

class _VendorOrdersScreenState extends State<VendorOrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  _SortMode _sortMode = _SortMode.newestFirst;

  static const List<OrderTab> _tabs = [
    OrderTab.newOrders,
    OrderTab.preparing,
    OrderTab.completed,
    OrderTab.cancelled,
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool _statusMatchesTab(OrderStatus status, OrderTab tab) {
    switch (tab) {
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

  String _emptyTitle(OrderTab tab) {
    switch (tab) {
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

  String _emptySubtitle(OrderTab tab) {
    switch (tab) {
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

  List<Order> _sortOrders(List<Order> orders) {
    final sorted = List<Order>.from(orders);
    switch (_sortMode) {
      case _SortMode.newestFirst:
        sorted.sort((a, b) => b.orderDate.compareTo(a.orderDate));
        break;
      case _SortMode.oldestFirst:
        sorted.sort((a, b) => a.orderDate.compareTo(b.orderDate));
        break;
      case _SortMode.highestAmount:
        sorted.sort((a, b) => b.totalAmount.compareTo(a.totalAmount));
        break;
      case _SortMode.lowestAmount:
        sorted.sort((a, b) => a.totalAmount.compareTo(b.totalAmount));
        break;
    }
    return sorted;
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Sort Orders',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                _buildSortOption('Newest first', _SortMode.newestFirst),
                _buildSortOption('Oldest first', _SortMode.oldestFirst),
                _buildSortOption('Highest amount', _SortMode.highestAmount),
                _buildSortOption('Lowest amount', _SortMode.lowestAmount),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSortOption(String label, _SortMode mode) {
    final isSelected = _sortMode == mode;
    return ListTile(
      leading: Icon(
        isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
        color: isSelected ? const Color(0xFF1976D2) : Colors.grey,
      ),
      title: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? const Color(0xFF1976D2) : AppColors.textPrimary,
        ),
      ),
      onTap: () {
        setState(() {
          _sortMode = mode;
        });
        Navigator.pop(context);
      },
    );
  }

  void _acceptOrder(Order order) {
    context.read<AppProvider>().updateOrderStatus(
          order.id,
          OrderStatus.confirmed,
        );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Order accepted'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _rejectOrder(Order order) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Reject Order'),
        content: Text(
          'Are you sure you want to reject order ${order.id}? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<AppProvider>().updateOrderStatus(
                    order.id,
                    OrderStatus.cancelled,
                  );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Order rejected'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Reject'),
          ),
        ],
      ),
    );
  }

  void _markReadyForDelivery(Order order) {
    context.read<AppProvider>().updateOrderStatus(
          order.id,
          OrderStatus.outForDelivery,
        );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Order marked ready for delivery'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showOrderDetails(Order order) {
    final (statusLabel, statusColor) = _statusLabelAndColor(order.status);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.75,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          expand: false,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Drag handle
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Order ${order.id}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          statusLabel,
                          style: TextStyle(
                            color: statusColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Customer Info
                  _detailSectionTitle('Customer'),
                  const SizedBox(height: 8),
                  _detailRow(Icons.person_outline, order.customerName),
                  const SizedBox(height: 6),
                  _detailRow(Icons.phone_outlined, order.customerPhone),
                  const SizedBox(height: 16),

                  // Items
                  _detailSectionTitle('Items'),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        for (int i = 0; i < order.items.length; i++) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            child: Row(
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1976D2)
                                        .withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    '${order.items[i].quantity}x',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1976D2),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    order.items[i].productName,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ),
                                Text(
                                  'Rs. ${order.items[i].subtotal.toStringAsFixed(0)}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (i < order.items.length - 1)
                            Divider(height: 1, color: Colors.grey[200]),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Price Breakdown
                  _detailSectionTitle('Payment'),
                  const SizedBox(height: 8),
                  _priceRow('Items Total',
                      'Rs. ${order.itemsTotal.toStringAsFixed(0)}'),
                  const SizedBox(height: 6),
                  _priceRow('Delivery Charge',
                      'Rs. ${order.deliveryCharge.toStringAsFixed(0)}'),
                  const SizedBox(height: 6),
                  const Divider(),
                  const SizedBox(height: 6),
                  _priceRow(
                    'Total Amount',
                    'Rs. ${order.totalAmount.toStringAsFixed(0)}',
                    isBold: true,
                  ),
                  const SizedBox(height: 16),

                  // Delivery Address
                  _detailSectionTitle('Delivery Address'),
                  const SizedBox(height: 8),
                  _detailRow(Icons.location_on_outlined, order.deliveryAddress),
                  const SizedBox(height: 16),

                  // Special Instructions
                  if (order.specialInstructions.isNotEmpty) ...[
                    _detailSectionTitle('Special Instructions'),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.amber[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.amber[200]!),
                      ),
                      child: Text(
                        order.specialInstructions,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.amber[900],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Order Time
                  _detailSectionTitle('Order Time'),
                  const SizedBox(height: 8),
                  _detailRow(
                    Icons.access_time_outlined,
                    formatDateTime(order.orderDate),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _detailSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.grey[600],
      ),
    );
  }

  Widget _detailRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget _priceRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isBold ? AppColors.textPrimary : Colors.grey[600],
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        top: false,
        child: Consumer<AppProvider>(
          builder: (context, provider, _) {
            final shopId = provider.myShop?.id ?? 'shop1';
            final orders = provider.getVendorOrders(shopId);

            return Column(
              children: [
                _buildGradientHeader(orders),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: _tabs.map((tab) {
                      final filtered = orders
                          .where((o) => _statusMatchesTab(o.status, tab))
                          .toList();
                      final sorted = _sortOrders(filtered);
                      return sorted.isEmpty
                          ? _buildEmptyState(tab)
                          : ListView.builder(
                              padding: const EdgeInsets.all(20),
                              itemCount: sorted.length,
                              itemBuilder: (context, index) =>
                                  _buildOrderCard(sorted[index]),
                            );
                    }).toList(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildGradientHeader(List<Order> orders) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1976D2), Color(0xFF1565C0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 16,
              left: 20,
              right: 20,
              bottom: 16,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Orders',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.filter_list_rounded,
                        color: Colors.white),
                    onPressed: _showFilterSheet,
                  ),
                ),
              ],
            ),
          ),
          // Tab Bar in pill container
          Container(
            margin: const EdgeInsets.only(left: 20, right: 20, bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              labelColor: const Color(0xFF1976D2),
              unselectedLabelColor: Colors.white,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              tabs: const [
                Tab(text: 'New'),
                Tab(text: 'Preparing'),
                Tab(text: 'Done'),
                Tab(text: 'Cancelled'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(OrderTab tab) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_bag_outlined,
                size: 40,
                color: Colors.grey[400],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              _emptyTitle(tab),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              _emptySubtitle(tab),
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderCard(Order order) {
    final (statusLabel, statusColor) = _statusLabelAndColor(order.status);
    final itemSummary = order.items.length == 1
        ? order.items.first.productName
        : '${order.items.first.productName} +${order.items.length - 1} more';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () => _showOrderDetails(order),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Top Row: Avatar + Name + Amount
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: statusColor.withOpacity(0.15),
                      child: Text(
                        order.customerName.isNotEmpty
                            ? order.customerName[0]
                            : '?',
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.customerName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            order.id,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Rs. ${order.totalAmount.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${order.items.length} items',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Items summary
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    itemSummary,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(height: 1),
                const SizedBox(height: 12),
                // Bottom Row: Status + Time + View Details
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.circle, size: 8, color: statusColor),
                          const SizedBox(width: 6),
                          Text(
                            statusLabel,
                            style: TextStyle(
                              color: statusColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      formatTime(order.orderDate),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () => _showOrderDetails(order),
                      icon: const Icon(Icons.remove_red_eye_rounded, size: 16),
                      label: const Text('Details'),
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFF1976D2),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        textStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                // Action buttons for new/preparing orders
                if (order.status == OrderStatus.placed) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _rejectOrder(order),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.error,
                            side: const BorderSide(color: AppColors.error),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text('Reject'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _acceptOrder(order),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1976D2),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text('Accept'),
                        ),
                      ),
                    ],
                  ),
                ] else if (order.status == OrderStatus.preparing) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _markReadyForDelivery(order),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1976D2),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text('Ready for Delivery'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  (String, Color) _statusLabelAndColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.placed:
      case OrderStatus.confirmed:
        return ('New', const Color(0xFF1976D2));
      case OrderStatus.preparing:
      case OrderStatus.outForDelivery:
        return ('Preparing', const Color(0xFF1976D2));
      case OrderStatus.delivered:
        return ('Completed', const Color(0xFF1976D2));
      case OrderStatus.cancelled:
        return ('Cancelled', AppColors.error);
    }
  }
}
