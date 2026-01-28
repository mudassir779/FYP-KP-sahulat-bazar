import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../app/theme.dart';
import '../providers/app_provider.dart';
import '../models/user.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final user = appProvider.user;
        final isShopOwner = appProvider.activeRole == UserRole.shopOwner;
        final userName = user?.name ?? 'Ali Khan';
        final userInitial = userName.isNotEmpty ? userName[0].toUpperCase() : 'A';

        return Drawer(
          width: double.infinity,
          backgroundColor: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(0),
                bottomRight: Radius.circular(0),
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // User Profile Header
                  Container(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        // Avatar
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              userInitial,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Name and Role
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                userName,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  isShopOwner ? 'Shop Owner Mode' : 'Consumer Mode',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Close Button
                        IconButton(
                          icon: const Icon(
                            Icons.close,
                            color: AppColors.textPrimary,
                            size: 24,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                  ),
                  // Switch Mode Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: GestureDetector(
                      onTap: () {
                        appProvider.setActiveRole(
                          isShopOwner ? UserRole.consumer : UserRole.shopOwner,
                        );
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: AppColors.secondary.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                LucideIcons.refreshCw,
                                size: 18,
                                color: AppColors.secondary,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                isShopOwner
                                    ? 'Switch to Consumer Mode'
                                    : 'Switch to Shop Owner Mode',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.secondary,
                                ),
                              ),
                            ),
                            const Icon(
                              LucideIcons.chevronRight,
                              size: 20,
                              color: AppColors.secondary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Menu Section
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        // Consumer Menu Section
                        if (!isShopOwner) ...[
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                            child: Text(
                              'CONSUMER MENU',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                          _buildMenuItem(
                            context: context,
                            icon: Icons.home,
                            iconColor: AppColors.primary,
                            title: 'Home',
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          _buildMenuItem(
                            context: context,
                            icon: LucideIcons.store,
                            iconColor: AppColors.primary,
                            title: 'Browse Shops',
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          _buildMenuItem(
                            context: context,
                            icon: LucideIcons.package,
                            iconColor: AppColors.primary,
                            title: 'My Orders',
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          _buildMenuItem(
                            context: context,
                            icon: Icons.warning,
                            iconColor: AppColors.primary,
                            title: 'My Complaints',
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          _buildMenuItem(
                            context: context,
                            icon: LucideIcons.trendingUp,
                            iconColor: AppColors.primary,
                            title: 'Price Trends',
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                        // Shop Owner Menu Section
                        if (isShopOwner) ...[
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                            child: Text(
                              'SHOP OWNER MENU',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                          _buildMenuItem(
                            context: context,
                            icon: LucideIcons.layoutDashboard,
                            iconColor: AppColors.secondary,
                            title: 'Dashboard',
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          _buildMenuItem(
                            context: context,
                            icon: LucideIcons.package,
                            iconColor: AppColors.secondary,
                            title: 'Products',
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          _buildMenuItem(
                            context: context,
                            icon: LucideIcons.clipboardList,
                            iconColor: AppColors.secondary,
                            title: 'Orders',
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          _buildMenuItem(
                            context: context,
                            icon: Icons.analytics,
                            iconColor: AppColors.secondary,
                            title: 'Sales Report',
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                        // Settings Section
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                          child: Text(
                            'SETTINGS',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        _buildMenuItem(
                          context: context,
                          icon: Icons.settings,
                          iconColor: AppColors.textSecondary,
                          title: 'Settings',
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        _buildMenuItemWithSubtitle(
                          context: context,
                          icon: LucideIcons.globe,
                          iconColor: AppColors.textSecondary,
                          title: 'Language',
                          subtitle: 'English',
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        _buildMenuItem(
                          context: context,
                          icon: Icons.help_outline,
                          iconColor: AppColors.textSecondary,
                          title: 'Help & Support',
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        _buildMenuItem(
                          context: context,
                          icon: Icons.info_outline,
                          iconColor: AppColors.textSecondary,
                          title: 'About',
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                  // Logout Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    child: GestureDetector(
                      onTap: () {
                        appProvider.logout();
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          color: AppColors.error.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              LucideIcons.logOut,
                              size: 20,
                              color: AppColors.error,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Logout',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.error,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // App Version
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      children: [
                        const Text(
                          'KP Sahulat Bazaar',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Version 1.0.0',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Icon(
                LucideIcons.chevronRight,
                size: 20,
                color: AppColors.textSecondary.withOpacity(0.6),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItemWithSubtitle({
    required BuildContext context,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                LucideIcons.chevronRight,
                size: 20,
                color: AppColors.textSecondary.withOpacity(0.6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
