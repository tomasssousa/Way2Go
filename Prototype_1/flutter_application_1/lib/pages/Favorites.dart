import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:Way2Go/pages/Schedule.dart';
import 'package:Way2Go/ui/widgets/AppBar.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        title: 'Hi User!',
        onLeadingTap: () {},
        leadingIconPath: 'assets/icons/person.svg',
        actions: [
          IconButton(
            onPressed: () {
              // Handle notifications icon tap
            },
            icon: SvgPicture.asset(
              'assets/icons/bell.svg',
              height: 20,
              width: 20,
            ),
            tooltip: 'Notifications',
          ),
        ],
      ),
      backgroundColor: Color(0xff6D93AE),
      body: Container(
        width: double.infinity,
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  margin: EdgeInsets.all(16.0),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SchedulePage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 12.0),
                    ),
                    child: Icon(Icons.arrow_back),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
