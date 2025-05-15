import 'package:coffee_app/Models/coffee.dart';
import 'package:coffee_app/Models/coffeeShop.dart';
import 'package:coffee_app/components/coffeeTile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  void addToCart(Coffee coffee) {
    Provider.of<CoffeeShop>(context, listen: false).addItemToCart(coffee);

    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(
                "Successfully added to card",
                style: TextStyle(fontSize: 16),
              ),
              icon: Icon(Icons.task_alt),
              iconColor: Colors.green,
              backgroundColor: Colors.brown[50],
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CoffeeShop>(
        builder: (context, value, child) => SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  children: [
                    Text("How would you like your coffee?",
                        style: TextStyle(fontSize: 20)),
                    SizedBox(
                      height: 25,
                    ),
                    Expanded(
                        child: ListView.builder(
                            itemCount: value.coffeeList.length,
                            itemBuilder: (context, index) {
                              // get individual coffee
                              Coffee eachCoffee = value.coffeeList[index];
                              // return list tile for this coffee
                              return CoffeeTile(
                                coffee: eachCoffee,
                                icon: const Icon(Icons.shopping_bag),
                                onPressed: () => addToCart(eachCoffee),
                              );
                            }))
                  ],
                ),
              ),
            ));
  }
}
