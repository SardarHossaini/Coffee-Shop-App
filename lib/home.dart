import 'package:coffee_app/cartPage.dart';
import 'package:coffee_app/components/bottomNav.dart';
import 'package:coffee_app/const.dart';
import 'package:coffee_app/shopPage.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void NavigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> page = [
    ShopPage(),
    CartPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundcolor,
      bottomNavigationBar: MyBottomNavBar(
        onChange: (index) => NavigateBottomBar(index),
      ),
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: Text("Coffee"),
      ),
      body: page[_selectedIndex],
    );
  }
}
