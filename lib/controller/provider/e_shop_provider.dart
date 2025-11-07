import 'dart:convert';

import 'package:e_shopping/controller/provider/pref_method.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'products.dart';

class EShopProvider extends ChangeNotifier {

  int selectedIndex = -1;

  List selectedNameIndex = []; 

  List cartItems = [];
   
  List<Map<String, dynamic>> get productsList {
    if (productsdata != null &&
        productsdata is List &&
        productsdata.isNotEmpty &&
        productsdata[0]["products"] != null) {
      return List<Map<String, dynamic>>.from(productsdata[0]["products"]);
    }
    return [];
  }

  void selectProductByIndex(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  void addToCart(Map<String, dynamic> product) {
  final alreadyInCart = cartItems.any((item) => item["id"] == product["id"]);
    if (!alreadyInCart) {
      cartItems.add(product);
      notifyListeners();
    }

}

  void removeFromCart(dynamic product) {
    if (product is Map<String, dynamic>) {
      cartItems.removeWhere((item) => item["id"] == product["id"]);
      notifyListeners();
    }
  }

  bool isInCart(Map<String, dynamic> product) {
    return cartItems.any((item) => item["id"] == product["id"]);
  }

  void toggleCart(Map<String, dynamic> product) {
    if (isInCart(product)) {
      cartItems.removeWhere((item) => item["id"] == product["id"]);
    } else {
      cartItems.add(product);
    }
    notifyListeners();
  }

  int get cartCount => cartItems.length;


 selectNames(index){
  selectedNameIndex.add(index);
  PrefMethod.saveNames(PrefMethod.names, selectedIndex);
  notifyListeners();
 }

 getNames() async
 {
     var data = await PrefMethod.getNames(PrefMethod.names);
     selectedNameIndex = data ?? [];
     notifyListeners(); 
 }

    
}


