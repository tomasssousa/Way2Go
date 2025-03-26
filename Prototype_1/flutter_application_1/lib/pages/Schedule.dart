import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import '../ui/widgets/map.dart';

class SchedulePage extends StatefulWidget{
  const SchedulePage({super.key});
  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage>{


  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: appBar(),
      backgroundColor: Color(0xff6D93AE),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff6D93AE),
              Color(0xff415F74),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //const SizedBox(height: 20,),
            _initialTitle(),
            //const SizedBox(height: 20,),
            _searchField(),
            //const SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'Nearest Station',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        blurRadius: 10.0,
                        color: Color(0xff415F74),
                        offset: Offset(2.0, 2.0),
                      ),
                    ],
                  ),
                )
              ],
            ),
            Container(
              height: 300,
              child : MapWidget(),
            ),
          ],
        ),
      )
    );
  }

  Container _searchField() {
    return Container(
            margin: EdgeInsets.only(top:2,left:20,right:20),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Color(0xff1D1617).withOpacity(0.11),
                  blurRadius: 40,
                  spreadRadius: 0.0
                ),
              
              ]
            ),
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.all(15),
                hintText: 'Search Route',
                hintStyle: TextStyle(
                  color: Color(0xff887B7B),
                  fontSize: 14
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(
                    'assets/icons/Search.svg',
                    width: 15,
                    height: 15,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none
                )
              ),
            ),
          
          );
  }

  Padding _initialTitle() {
    return Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Text(
            'Where do you want\nto go?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w600,
              shadows: [
                Shadow(
                  blurRadius: 10.0,
                  color: Color(0xff415F74),
                  offset: Offset(2.0, 2.0),
                )
              ]
            ),
          ),
        );
  }

  AppBar appBar() {
    return AppBar(
      title: Text(
        'Hi Gustavo!',
        style: TextStyle(
          color: Colors.black,
          fontSize: 12,
          fontWeight: FontWeight.bold
        ),
      ),
      backgroundColor: Color(0xff415F74),
      elevation: 0.0,
      leading: GestureDetector(
        onTap: (){

        },
        child: Container(
          width: 40,
          height: 40,
          margin: EdgeInsets.all(10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Color(0xff537A95),
            borderRadius: BorderRadius.circular(60),
          ),
          child: SvgPicture.asset(
            'assets/icons/person.svg',
            height: 20,
            width: 20,
          ),
        ),
      ),
      /*
      actions: [
        GestureDetector(
          onTap: (){

          },
          child: Container(
            margin: EdgeInsets.all(10),
            alignment: Alignment.center,
            width: 37,
            decoration: BoxDecoration(
              color: Color(0xff537A95),
              borderRadius: BorderRadius.circular(60)
            ),
            child: SvgPicture.asset(
              'assets/icons/bell.svg',
              height: 20,
              width: 20,
            ),
          ),
        )
      ],
      */
    );
  }
}