import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:Way2Go/firebase_options.dart';
import 'package:Way2Go/pages/Schedule.dart';
import 'ui/widgets/map.dart';
import 'package:Way2Go/pages/Home.dart';
import 'package:Way2Go/pages/Favorites.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Way2Go',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 46, 107, 183)),
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      initialRoute: '/home', // Set the initial route
      routes: {
        '/home': (context) => const HomePage(),
        '/schedule': (context) => const SchedulePage(),
        '/favorites': (context) => const FavoritesPage(), // Add this route
      },
      home: HomePage(),
    );
  }
}
