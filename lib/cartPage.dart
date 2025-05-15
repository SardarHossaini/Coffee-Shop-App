import 'package:coffee_app/Models/coffee.dart';
import 'package:coffee_app/Models/coffeeShop.dart';
import 'package:coffee_app/components/coffeeTile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  void deleteFromCart(Coffee coffee) {
    Provider.of<CoffeeShop>(context, listen: false).removeItemFromCart(coffee);
  }

  void payNow() {
    // Payment method
  }
  @override
  Widget build(BuildContext context) {
    return Consumer<CoffeeShop>(
        builder: ((context, value, child) => SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  children: [
                    Text(
                      "Your Cart",
                      style: TextStyle(fontSize: 20),
                    ),
                    Expanded(
                        child: ListView.builder(
                            itemCount: value.userCoffee.length,
                            itemBuilder: (context, index) {
                              // get individual coffee
                              Coffee eachUserCoffee = value.userCoffee[index];
                              // return list tile for this coffee
                              return CoffeeTile(
                                coffee: eachUserCoffee,
                                icon: Icon(Icons.delete),
                                onPressed: () => deleteFromCart(eachUserCoffee),
                              );
                            })),
                    GestureDetector(
                      onTap: payNow,
                      child: Container(
                        padding: EdgeInsets.all(18),
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: Colors.brown,
                            borderRadius: BorderRadius.circular(10)),
                        child: Center(
                          child: Text(
                            "Pay Now",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )));
  }
}
