import 'package:flutter/material.dart';
import 'package:pokecard_dex/router.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      theme: ThemeData(
        appBarTheme: const AppBarTheme(backgroundColor: Color.fromARGB(255, 19, 255, 113)),
        colorScheme: ColorScheme.fromSwatch(
          accentColor: const Color.fromARGB(255, 227, 255, 19),
        ),
      ),
    );
  }
}
