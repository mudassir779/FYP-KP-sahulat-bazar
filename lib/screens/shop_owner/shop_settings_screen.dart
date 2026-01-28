import 'package:flutter/material.dart';
import '../../app/theme.dart';

class ShopSettingsScreen extends StatelessWidget {
  const ShopSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Shop Settings'),
        automaticallyImplyLeading: false,
      ),
      body: const Center(
        child: Text('Shop Settings Screen'),
      ),
    );
  }
}
