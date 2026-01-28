import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../app/theme.dart';
import '../../models/complaint.dart';
import '../../models/location.dart';
import '../../widgets/badges/status_badge.dart';
import '../../utils/helpers.dart';
import 'file_complaint_screen.dart';

enum FilterStatus { all, pending, underReview, resolved }

class ComplaintsScreen extends StatefulWidget {
  const ComplaintsScreen({super.key});

  @override
  State<ComplaintsScreen> createState() => _ComplaintsScreenState();
}

class _ComplaintsScreenState extends State<ComplaintsScreen> {
  FilterStatus _filterStatus = FilterStatus.all;

  // Mock complaints data
  final List<Complaint> _complaints = [
    Complaint(
      id: 'COMP-20260126-001',
      userId: 'user1',
      userName: 'Ali Khan',
      userPhone: '0313-5230062',
      productName: 'Tomato',
      productId: '1',
      officialPrice: 85,
      chargedPrice: 130,
      priceDifference: 45,
      shopName: 'Unknown Shop',
      shopLocation: ShopLocation(
        lat: 35.2230,
        lng: 72.3610,
        address: 'Near Main Bazaar, Mingora',
      ),
      photoUrls: [],
      userLocation: Location(lat: 35.2250, lng: 72.3620),
      description: 'The shop charged me Rs. 130 per KG for tomatoes when the official price is Rs. 85',
      status: ComplaintStatus.underReview,
      filedDate: DateTime(2026, 1, 26, 9, 15),
      reviewDate: DateTime(2026, 1, 27, 11, 0),
    ),
    Complaint(
      id: 'COMP-20260120-002',
      userId: 'user1',
      userName: 'Ali Khan',
      userPhone: '0313-5230062',
      productName: 'Sugar',
      productId: '12',
      officialPrice: 140,
      chargedPrice: 160,
      priceDifference: 20,
      shopName: 'Local General Store',
      shopLocation: ShopLocation(
        lat: 35.2240,
        lng: 72.3600,
        address: 'Street 5, Mingora',
      ),
      photoUrls: [],
      userLocation: Location(lat: 35.2250, lng: 72.3620),
      description: 'Sugar was sold at Rs. 160 instead of official rate',
      status: ComplaintStatus.resolved,
      filedDate: DateTime(2026, 1, 20, 16, 30),
      reviewDate: DateTime(2026, 1, 21, 10, 0),
      resolvedDate: DateTime(2026, 1, 23, 14, 0),
      adminResponse: 'Shop owner has been warned and agreed to follow official prices.',
      actionTaken: 'Warning issued to shop owner',
    ),
  ];

  int get _pendingCount => _complaints.where((c) => c.status == ComplaintStatus.pending).length;
  int get _reviewingCount => _complaints.where((c) => c.status == ComplaintStatus.underReview).length;
  int get _resolvedCount => _complaints.where((c) => c.status == ComplaintStatus.resolved).length;

  List<Complaint> get _filteredComplaints {
    if (_filterStatus == FilterStatus.all) return _complaints;
    return _complaints.where((c) {
      switch (_filterStatus) {
        case FilterStatus.pending:
          return c.status == ComplaintStatus.pending;
        case FilterStatus.underReview:
          return c.status == ComplaintStatus.underReview;
        case FilterStatus.resolved:
          return c.status == ComplaintStatus.resolved;
        case FilterStatus.all:
          return true;
      }
    }).toList();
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
            // Filter Buttons
            _buildFilterButtons(),
            // Summary Statistics
            _buildSummaryStats(),
            // Complaints List
            Expanded(
              child: _filteredComplaints.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _filteredComplaints.length,
                      itemBuilder: (context, index) {
                        return _buildComplaintCard(_filteredComplaints[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const FileComplaintScreen()),
          );
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.primary, // Dark green background
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const Expanded(
            child: Text(
              'My Complaints',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.filter_list, color: Colors.white, size: 20),
              onPressed: () {
                // Show filter options
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildFilterButton(
              'All Complaints',
              FilterStatus.all,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildFilterButton(
              'Pending',
              FilterStatus.pending,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildFilterButton(
              'Under Review',
              FilterStatus.underReview,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildFilterButton(
              'Resolved',
              FilterStatus.resolved,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(String label, FilterStatus status) {
    final isSelected = _filterStatus == status;
    return GestureDetector(
      onTap: () => setState(() => _filterStatus = status),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryStats() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: _buildStatItem('$_pendingCount', 'Pending', const Color(0xFFFFC107)), // Yellow
          ),
          Container(width: 1, height: 50, color: AppColors.border),
          Expanded(
            child: _buildStatItem('$_reviewingCount', 'Reviewing', AppColors.info), // Blue
          ),
          Container(width: 1, height: 50, color: AppColors.border),
          Expanded(
            child: _buildStatItem('$_resolvedCount', 'Resolved', AppColors.primary), // Green
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildComplaintCard(Complaint complaint) {
    return GestureDetector(
      onTap: () {
        // Navigate to complaint detail
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with icon, product name, shop name, and status badge
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.error.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.warning,
                    size: 20,
                    color: AppColors.error,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        complaint.productName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        complaint.shopName,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                StatusBadge(status: complaint.status, size: StatusBadgeSize.small),
              ],
            ),
            const SizedBox(height: 16),
            // Price Comparison
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Charged',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        'Rs. ${complaint.chargedPrice.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.error,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Official',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        'Rs. ${complaint.officialPrice.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Difference',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        '+Rs. ${complaint.priceDifference.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            // Footer with date, ID, and details link
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Filed on ${formatDate(complaint.filedDate)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'ID: ${complaint.id}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    // Navigate to details
                  },
                  child: Row(
                    children: [
                      const Text(
                        'Details',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        LucideIcons.chevronRight,
                        size: 16,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.warning_outlined,
            size: 64,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            'No complaints found',
            style: TextStyle(
              fontSize: 18,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
