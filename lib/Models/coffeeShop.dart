import 'package:flutter/material.dart';
import 'coffee.dart';

class CoffeeShop extends ChangeNotifier {
  // List of Coffees
  final List<Coffee> _shop = [
    // Black coffee
    Coffee(name: 'Long Black', price: "4.50", pathImage: "assets/coffee1.png"),
    // lotte
    Coffee(name: 'Lotte', price: "3.90", pathImage: "assets/coffee2.png"),
    // espresso
    Coffee(name: 'Espresso', price: "5.10", pathImage: "assets/coffee3.png"),
    // iced coffee
    Coffee(name: 'Iced Coffee', price: "4.80", pathImage: "assets/coffee4.png"),
  ];

  // user cart
  List<Coffee> _user_cart = [];
  // get coffee list
  List<Coffee> get coffeeList => _shop;
  // get user cart
  List<Coffee> get userCoffee => _user_cart;
  // add item to cart
  void addItemToCart(Coffee coffee) {
    _user_cart.add(coffee);
  }

  // remove item from cart
  void removeItemFromCart(Coffee coffee) {
    _user_cart.remove(coffee);
  }
}
