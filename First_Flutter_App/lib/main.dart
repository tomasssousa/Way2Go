import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp()); //only tells flutter to run the app
  //defined in my app
}

/*The code in MyApp sets up the whole app. 
It creates the app-wide state 
(more on this later), names the app, defines the visual theme, and sets the "home" widget—the starting point of your app*/

/*Widgets are the elements from which you build every Flutter app. As you can see, even the app itself is a widget. */

class MyApp extends StatelessWidget { //MyApp is a part of StatelessWidget
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'Namer App',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        ),
        home: MyHomePage(),
      ),
    );
  }
}

//the MyApp state defines the data the app needs
//to function
class MyAppState extends ChangeNotifier {
  var current = WordPair.random();

  void getNext(){
    current = WordPair.random(); //reassigns current with a new WordPair
    notifyListeners();//calls notifyListeners() (a method of ChangeNotifier) that ensures anyone watching MyAppState is notified
  }

  var favorites = <WordPair>[]; //list of type WordPair

  void toggleFavorite(){
    if(favorites.contains(current)){
      favorites.remove(current); //if current is present remove it
    } else{
      favorites.add(current); //if not then add it!
    }
    notifyListeners();
  }
} //the changenotifier class means that it can notify others about its own
//changes!

/*
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // <- 1 //build is automatically called every time the widget's circumstances change, so that the widget is always up to date!
    var appState = context.watch<MyAppState>(); // <- 2; tracks the app's current state, using the watch method
    var pair = appState.current; //it is a WordPair

    IconData icon;
    if(appState.favorites.contains(pair)){
      icon = Icons.favorite; //if favorites list contains the word then show full heart
    } else{
      icon = Icons.favorite_border; //if not then show empty heart
    }

    return Scaffold(
      //<- 3; every build method must return a widget, a nested tree of widgets, in this case the top-level widget is Scaffold
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          //<-4; Column is one of the most basic layout widgets in Flutter. It takes any number of children and puts them in a column from top to bottom
          children: [
            //the children of the Column widget
            //Text('A random AWESOME idea:'), //<-5; simple text
            BigCard(pair: pair), //<-6; takes appState and accesses current(which is a WordPair) and applies LowerCase to it
            //Add this!
            SizedBox(height: 10,), //add separation between the BigCard and Button
            Row(
              mainAxisSize: MainAxisSize.min, //this tells Row not to take all available horizontal space
              children: [
                ElevatedButton.icon(onPressed: () {appState.toggleFavorite();} ,icon: Icon(icon), label: Text('Like'),),
                SizedBox(width: 15,),
                ElevatedButton(
                  onPressed: () {
                    appState.getNext();
                  },
                  child: Text('Next!'),
                ),
              ],
            ),
          ], //children
        ),
      ),
    );
  }
}
*/

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var selectedIndex = 0; //the index of icons on Navigation Bar

  @override
  Widget build(BuildContext context) {
    Widget page;
    switch (selectedIndex){
      case 0: //home select
        page = GeneratorPage();
        break;
      case 1: //heart select
        page = FavoritesPage();
        break;
      default:
        throw UnimplementedError('no widget for $selectedIndex');
    }
    return LayoutBuilder(
      builder: (context,constraints) {
        return Scaffold(
          body: Row( //row is the full screen
            children: [ //has 2 widgets, the SafeAre and an Expanded widget
              SafeArea(
                child: NavigationRail(
                  extended: constraints.maxWidth >= 600,
                  //if home page is big enough then show the labels
                  destinations: [
                    NavigationRailDestination(
                      icon: Icon(Icons.home),
                      label: Text('Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.favorite),
                      label: Text('Favorites'),
                    ),
                  ],
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (value) {
                    setState(() {
                      selectedIndex = value; //makes the UI update
                    });
                  },
                ),
              ),
              Expanded(
                child: Container(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: page,
                ),
              ),
            ],
          ),
        );
      }
    );
  }
}

//All previous HomePage content went to the GeneratorPage
class GeneratorPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    var pair = appState.current;

    IconData icon;
    if (appState.favorites.contains(pair)) {
      icon = Icons.favorite;
    } else {
      icon = Icons.favorite_border;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BigCard(pair: pair),
          SizedBox(height: 10),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  appState.toggleFavorite();
                },
                icon: Icon(icon),
                label: Text('Like'),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  appState.getNext();
                },
                child: Text('Next'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class BigCard extends StatelessWidget {
  const BigCard({
    super.key,
    required this.pair,
  });

  final WordPair pair;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context); //the code requests
    //the app's current theme

    final style = theme.textTheme.displayMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
    );

    return Card(
      color: theme.colorScheme.primary,
      elevation: 15,
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Text(pair.asPascalCase,style: style,semanticsLabel: "${pair.first} ${pair.second}",),
      ),
    );
  }
}

class FavoritesPage extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    var appState = context.watch<MyAppState>(); //gets current state of the app

    if (appState.favorites.isEmpty){
      return Center(child: Text('No favorites yet.'),); //if favorites is empty, then print at center this text
    }

    //otherwise it returns a (scrollable) list 
    //ListTile represents a single tile of a List
    return ListView(
      children: [ //the list has 2 children
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text('You have '
            '${appState.favorites.length} favorites:'),
        ),
        for (var pair in appState.favorites)
          ListTile(
            leading: Icon(Icons.favorite),
            title: Text(pair.asLowerCase),
          )
      ],
    );
  }
}
