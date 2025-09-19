import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppProvider(),
      child: Consumer<AppProvider>(
        builder: (context, appProvider, child) {
          return MaterialApp(
            title: 'Berea SDA Bilingual Hymnal',
            theme: ThemeData(
              primarySwatch: Colors.blue,
              brightness: appProvider.settings.brightness < 0.5 
                  ? Brightness.dark 
                  : Brightness.light,
              visualDensity: VisualDensity.adaptivePlatformDensity,
            ),
            home: const HomeScreen(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
