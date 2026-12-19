import 'package:material_ui/material_ui.dart';

import 'data/sample_products.dart';
import 'screens/catalog_page.dart';

void main() {
  runApp(const MyApp());
}

// Root application with light and dark theme support.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Stores the current application theme.
  ThemeMode _themeMode = ThemeMode.light;

  // Switches between light and dark mode.
  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Study Essentials Catalog',

      // Light Material 3 theme.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
      ),

      // Dark Material 3 theme using the same seed color.
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),

      themeMode: _themeMode,

      home: CatalogPage(
        items: sampleProducts,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
