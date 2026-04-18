import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
//inisialisasi data variable
  final String name;
  final String price;
  final String imageUrl;

  //constructor untuk menerima data
  HomePage({
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('halaman utama'),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Column(
        crossAxisAlignment: .start,
        children: [
          Image.network(imageUrl),
          Text('Harga: $price', style: TextStyle(fontSize: 16)),
          Text(
            name,
            style: TextStyle(fontSize: 18, fontWeight: .bold),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            child: Text(
              'lihat detail',
              style: TextStyle(fontSize: 14),
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            },
          ),
        ],
      ),
    );
  }
}