import 'package:coffee_app/components/bottomNav.dart';
import 'package:coffee_app/const.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundcolor,
      bottomNavigationBar: MyBottomNavBar(),
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: Text("Coffee"),
      ),
    );
  }
}
