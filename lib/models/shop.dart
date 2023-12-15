import 'package:flutter/material.dart';
import 'package:newapp/models/product.dart';

class Shop extends ChangeNotifier{
  // product for sale 
  final List<Product>_shop=[
    // Product 1
    Product(
      name: "Enhance Sun Glass",
      price: 299.9,
      description: "Choose sunglasses with 100% UV protection to shield your eyes from harmful rays and enhance style.  ",
      imagePath:'assets/glass.png',
    ),
    
    // Product 2
    Product(
      name: "Sony DSLR",
      price: 3500.0,
      description: "Invest in a powerful DSLR with high megapixels, fast autofocus, and versatile lenses for exceptional photo and video quality.",
      imagePath:'assets/dslr.png',
    ),

    // Product 3
    Product(
      name: "Noice A6",
      price:19.9,
      description: "Choose a powerful smartwatch with robust health tracking, long battery life, and compatibility with your device ecosystem for optimal functionality.",
      imagePath:'assets/watch.png',

    ),

    // Product 4
    Product(
      name: "Nike Shoes",
      price: 99.99,
      description: "Choose Nike shoes with responsive cushioning and durable materials for superior performance and comfort during workouts.",
     imagePath:'assets/shoes.png',
    ),


  ];

  // user cart 
  List <Product> _cart=[];

  // get product list 
  List <Product> get shop=>_shop;

  // get user cart 
  List <Product> get cart =>_cart;

  // add item to cart 
  void addToCart(Product item){
    _cart.add(item);
    notifyListeners();
  }
      
  // remove item from cart 
  void removeFromCart(Product item){
    _cart.remove(item);
    notifyListeners();
  }
}