import 'package:flutter/material.dart';
import 'second_page.dart';
import  'home_page.dart';
void main() {
  runApp(
    MyApp());
}
class MyApp extends StatelessWidget{
  //membuat data produk
  final String name = "PCX 160";
  final String price = "20000";
  final String imageUrl = "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDHb0rlsNOWJDVj4Z-GW1W2ChwEBGzzql2AQ&s";
  final String description = "Motor PCX 160 Keluaran terbaru";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(
          name: name, price: price, imageUrl: imageUrl,
        ),
        '/second': (context) => SecondPage(
          name: name, price: price, imageUrl: imageUrl, description: description,
        ),
      },
    );
  }
}
