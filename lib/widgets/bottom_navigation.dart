import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../app/theme.dart';
import '../providers/app_provider.dart';
import '../models/user.dart';

class AppBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final isShopOwner = appProvider.activeRole == UserRole.shopOwner;

        if (isShopOwner) {
          return _buildShopOwnerNavigation(context, appProvider);
        } else {
          return _buildConsumerNavigation(context, appProvider);
        }
      },
    );
  }

  Widget _buildConsumerNavigation(BuildContext context, AppProvider provider) {
    final cartItemCount = provider.cartItemCount;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
            spreadRadius: 0,
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textSecondary,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 11,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 11,
          ),
          iconSize: 26,
          items: [
            BottomNavigationBarItem(
              icon: _AnimatedIcon(
                icon: Icons.home_outlined,
                selectedIcon: Icons.home,
                isSelected: currentIndex == 0,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: _AnimatedIcon(
                icon: LucideIcons.store,
                selectedIcon: LucideIcons.store,
                isSelected: currentIndex == 1,
              ),
              label: 'Shops',
            ),
            BottomNavigationBarItem(
              icon: _AnimatedCartIcon(
                isSelected: currentIndex == 2,
                cartItemCount: cartItemCount,
              ),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: _AnimatedIcon(
                icon: Icons.warning_outlined,
                selectedIcon: Icons.warning,
                isSelected: currentIndex == 3,
              ),
              label: 'Complaints',
            ),
            BottomNavigationBarItem(
              icon: _AnimatedIcon(
                icon: LucideIcons.user,
                selectedIcon: LucideIcons.user,
                isSelected: currentIndex == 4,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShopOwnerNavigation(BuildContext context, AppProvider provider) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
            spreadRadius: 0,
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.secondary,
          unselectedItemColor: AppColors.textSecondary,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 11,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 11,
          ),
          iconSize: 26,
          items: [
            BottomNavigationBarItem(
              icon: _AnimatedIcon(
                icon: Icons.dashboard_outlined,
                selectedIcon: Icons.dashboard,
                isSelected: currentIndex == 0,
              ),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: _AnimatedIcon(
                icon: LucideIcons.package,
                selectedIcon: LucideIcons.package,
                isSelected: currentIndex == 1,
              ),
              label: 'Products',
            ),
            BottomNavigationBarItem(
              icon: _AnimatedIcon(
                icon: LucideIcons.clipboardList,
                selectedIcon: LucideIcons.clipboardList,
                isSelected: currentIndex == 2,
              ),
              label: 'Orders',
            ),
            BottomNavigationBarItem(
              icon: _AnimatedIcon(
                icon: LucideIcons.settings,
                selectedIcon: LucideIcons.settings,
                isSelected: currentIndex == 3,
              ),
              label: 'Settings',
            ),
            BottomNavigationBarItem(
              icon: _AnimatedIcon(
                icon: LucideIcons.user,
                selectedIcon: LucideIcons.user,
                isSelected: currentIndex == 4,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedIcon extends StatefulWidget {
  final IconData icon;
  final IconData selectedIcon;
  final bool isSelected;

  const _AnimatedIcon({
    required this.icon,
    required this.selectedIcon,
    required this.isSelected,
  });

  @override
  State<_AnimatedIcon> createState() => _AnimatedIconState();
}

class _AnimatedIconState extends State<_AnimatedIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    if (widget.isSelected) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(_AnimatedIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected != oldWidget.isSelected) {
      if (widget.isSelected) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: widget.isSelected ? _scaleAnimation.value : 1.0,
          child: Icon(
            widget.isSelected ? widget.selectedIcon : widget.icon,
            color: widget.isSelected
                ? AppColors.primary
                : AppColors.textSecondary,
          ),
        );
      },
    );
  }
}

class _AnimatedCartIcon extends StatefulWidget {
  final bool isSelected;
  final int cartItemCount;

  const _AnimatedCartIcon({
    required this.isSelected,
    required this.cartItemCount,
  });

  @override
  State<_AnimatedCartIcon> createState() => _AnimatedCartIconState();
}

class _AnimatedCartIconState extends State<_AnimatedCartIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    if (widget.isSelected) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(_AnimatedCartIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected != oldWidget.isSelected) {
      if (widget.isSelected) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
    if (widget.cartItemCount != oldWidget.cartItemCount && widget.cartItemCount > 0) {
      _controller.forward().then((_) => _controller.reverse());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: widget.isSelected ? _scaleAnimation.value : 1.0,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                LucideIcons.shoppingCart,
                color: widget.isSelected
                    ? AppColors.primary
                    : AppColors.textSecondary,
              ),
              if (widget.cartItemCount > 0)
                Positioned(
                  right: -6,
                  top: -6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.error.withOpacity(0.3),
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Center(
                      child: Text(
                        widget.cartItemCount > 9 ? '9+' : '${widget.cartItemCount}',
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
