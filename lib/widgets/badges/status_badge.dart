import 'package:flutter/material.dart';
import '../../app/theme.dart';
import '../../models/order.dart';
import '../../models/complaint.dart';

class StatusBadge extends StatelessWidget {
  final dynamic status; // OrderStatus or ComplaintStatus
  final StatusBadgeSize size;

  const StatusBadge({
    super.key,
    required this.status,
    this.size = StatusBadgeSize.medium,
  });

  @override
  Widget build(BuildContext context) {
    final config = _getStatusConfig(status);
    final padding = size == StatusBadgeSize.small
        ? const EdgeInsets.symmetric(horizontal: 8, vertical: 4)
        : const EdgeInsets.symmetric(horizontal: 12, vertical: 6);
    final fontSize = size == StatusBadgeSize.small ? 10.0 : 12.0;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: config.bgColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        config.label,
        style: TextStyle(
          color: config.textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  _StatusConfig _getStatusConfig(dynamic status) {
    if (status is OrderStatus) {
      switch (status) {
        case OrderStatus.placed:
          return _StatusConfig('Order Placed', AppColors.warning.withOpacity(0.2), AppColors.warning);
        case OrderStatus.confirmed:
          return _StatusConfig('Confirmed', AppColors.info.withOpacity(0.2), AppColors.info);
        case OrderStatus.preparing:
          return _StatusConfig('Preparing', AppColors.info.withOpacity(0.2), AppColors.info);
        case OrderStatus.outForDelivery:
          return _StatusConfig('Out for Delivery', AppColors.secondary.withOpacity(0.2), AppColors.secondary);
        case OrderStatus.delivered:
          return _StatusConfig('Delivered', AppColors.primary.withOpacity(0.2), AppColors.primary);
        case OrderStatus.cancelled:
          return _StatusConfig('Cancelled', AppColors.error.withOpacity(0.2), AppColors.error);
      }
    } else if (status is ComplaintStatus) {
      switch (status) {
        case ComplaintStatus.pending:
          return _StatusConfig('Pending', AppColors.warning.withOpacity(0.2), AppColors.warning);
        case ComplaintStatus.underReview:
          return _StatusConfig('Under Review', AppColors.info.withOpacity(0.2), AppColors.info);
        case ComplaintStatus.resolved:
          return _StatusConfig('Resolved', AppColors.primary.withOpacity(0.2), AppColors.primary);
      }
    }
    return _StatusConfig('Pending', AppColors.warning.withOpacity(0.2), AppColors.warning);
  }
}

enum StatusBadgeSize { small, medium }

class _StatusConfig {
  final String label;
  final Color bgColor;
  final Color textColor;

  _StatusConfig(this.label, this.bgColor, this.textColor);
}
