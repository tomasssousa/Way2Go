import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

AppBar commonAppBar({
  required String title,
  VoidCallback? onLeadingTap,
  String? leadingIconPath,
  List<Widget>? actions,
}) {
  return AppBar(
    title: Text(
      title,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
    ),
    backgroundColor: const Color(0xff415F74),
    elevation: 0.0,
    leading: leadingIconPath != null
        ? IconButton(
            onPressed: onLeadingTap,
            icon: SvgPicture.asset(
              leadingIconPath,
              height: 20,
              width: 20,
            ),
            tooltip: 'Profile', // Optional tooltip
          )
        : null,
    actions: actions ??
        [
          IconButton(
            onPressed: () {
              // Handle bell icon tap
            },
            icon: SvgPicture.asset(
              'assets/icons/bell.svg',
              height: 20,
              width: 20,
            ),
            tooltip: 'Notifications', // Optional tooltip
          ),
        ],
  );
}

Widget commonBottomNavigationBar({
  required int currentIndex,
  required Function(int)
      onTap, //function tells the button what to do when pressed
}) {
  return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      backgroundColor: const Color(0xff415F74),
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.grey[400],
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.location_on),
          label: 'Map',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.star),
          label: 'Favorites',
        )
      ]);
}
