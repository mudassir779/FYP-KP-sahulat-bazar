import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme.dart';
import '../providers/app_provider.dart';
import 'main_navigation.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: MaterialApp(
        title: 'KP Sahulat Bazaar',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        home: const MainNavigation(),
      ),
    );
  }
}
