import 'package:flutter/material.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Text("How would you like your coffee?",
                style: TextStyle(fontSize: 20)),
            SizedBox(
              height: 25,
            ),
            Expanded(child: ListView.builder(itemBuilder: (context, index) {
              // get individual coffee

              // return list tile for this coffee
            }))
          ],
        ),
      ),
    );
  }
}
