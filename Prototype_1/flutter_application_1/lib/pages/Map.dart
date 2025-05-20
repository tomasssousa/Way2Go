import 'package:flutter/material.dart';
import 'package:Way2Go/ui/widgets/AppBar.dart';
import 'package:Way2Go/ui/widgets/map.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:Way2Go/domain/models/Stop.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  int _currentIndex = 1; // Map is the second tab
  bool isExpanded = false; //bool value to see if map is expanded or not
  /*When the bool isExpanded is false it shows only a preview of the Map with the button above it See full map. When isExpanded is true, then it shows the entire map expanded and draws a button to Close it again!*/
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        title: 'Hi User!',
        onLeadingTap: () {},
        leadingIconPath: 'assets/icons/person.svg',
      ),
      backgroundColor: const Color(0xff6D93AE),
      body: Center(
        child: isExpanded //if isExpanded is true
            ? Stack(
                children: [
                  //fullscreen map
                  Positioned.fill(
                    child: MapWidget(),
                  ),
                  Positioned(
                    //place the button at a specific place
                    top: 40,
                    right: 20,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          isExpanded = false;
                        });
                      },
                      child: Text('Close Full Map'),
                    ),
                  )
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isExpanded = true;
                      });
                    },
                    child: Text('See full Map!'),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  //map preview
                  SizedBox(
                    height: 300,
                    child: MapWidget(),
                  )
                ],
              ),
      ),
      bottomNavigationBar: commonBottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/schedule');
          } else if (index == 1) {
            // Already on Map, do nothing
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/favorites');
          }
        },
      ),
    );
  }
}
