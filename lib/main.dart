import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/plant_viewmodel.dart';
import 'viewmodels/theme_viewmodel.dart';
import 'views/plant_list_view.dart';
import 'themes/app_themes.dart';

void main() {
  runApp(const PlantGuideApp());
}

class PlantGuideApp extends StatelessWidget {
  const PlantGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => PlantViewModel()),
        ChangeNotifierProvider(create: (context) => ThemeViewModel()),
      ],
      child: Consumer<ThemeViewModel>(
        builder: (context, themeViewModel, child) {
          return MaterialApp(
            title: 'Guía de Plantas',
            debugShowCheckedModeBanner: false,
            theme: AppThemes.lightTheme,
            darkTheme: AppThemes.darkTheme,
            themeMode: themeViewModel.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: const PlantListView(),
          );
        },
      ),
    );
  }
}


