import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:Way2Go/firebase_options.dart';
import 'package:Way2Go/pages/Schedule.dart';
import 'package:provider/provider.dart';
import 'ui/widgets/map.dart';
import 'package:Way2Go/pages/Home.dart';
import 'package:Way2Go/pages/Favorites.dart';
import 'package:Way2Go/domain/models/providers/FilteredStopTimeProvider.dart';
import 'package:Way2Go/domain/models/Stop.dart';
import 'package:Way2Go/domain/models/Stop_Time.dart';
import 'package:Way2Go/domain/models/providers/Stop_Time_provider.dart';
import 'package:Way2Go/domain/models/providers/FavoriteStopTimesProvider.dart';
import 'package:Way2Go/pages/Map.dart';

List<Stop> allStops = [];
List<Stop_Time> allStopTimes = [];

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
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => FilteredStopTimeProvider()),
        ChangeNotifierProvider(
            create: (context) => StopTimeProvider()), //register the provider
        ChangeNotifierProvider(
            create: (context) => FavoriteStopTimesProvider()),
      ],
      child: MaterialApp(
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
          '/favorites': (context) => const FavoritesPage(),
          '/map': (context) => const MapPage(), // Add this route
        },
      ),
    );
  }
}
