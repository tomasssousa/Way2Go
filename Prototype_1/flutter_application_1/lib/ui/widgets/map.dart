import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import 'searchbar.dart';

class MapWidget extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  MapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      child: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(41.1579, -8.6291),
          initialZoom: 13.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.app',
          ),
          RichAttributionWidget(
            attributions: [
              TextSourceAttribution(
                'OpenStreetMap contributors',
                onTap: () =>
                    launchUrl(Uri.parse('https://openstreetmap.org/copyright')),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
//not working dk why

/* List<Marker> _createMarkers() {
  List<Marker> markers = [];
  for (var stop in stops) {
    markers.add(
      Marker(
        point: LatLng(double.parse(stop.stopLat), double.parse(stop.stopLon)),
        width: 80,
        height: 80,
        child: IconButton(
          icon: const Icon(Icons.location_on),
          color: Colors.red,
          iconSize: 40,
          onPressed: () {

            print('Marker tapped for stop ID: ${stop.stopID}');
            _showStopInfo(context, stop);
          },
        ),
      ),
    );
  }
  return markers;
}
 */