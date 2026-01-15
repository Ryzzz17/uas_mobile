import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import '../models/food_model.dart';
import 'detail_food_screen.dart';
import 'list_order_screen.dart';
import '../services/session_service.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _page = 0;
  final List<Food> foods = [
    Food(name: "Burger King", price: 50000, image: "🍔", description: "Burger sapi premium dengan keju meleleh."),
    Food(name: "Pizza Hot", price: 85000, image: "🍕", description: "Pizza topping lengkap sosis dan paprika."),
    Food(name: "Fried Chicken", price: 25000, image: "🍗", description: "Ayam goreng krispi bumbu spesial."),
    Food(name: "Sushi Roll", price: 45000, image: "🍣", description: "Sushi segar dengan salmon pilihan."),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Foodie Menu"),
        actions: [
          IconButton(icon: Icon(Icons.logout), onPressed: () async {
            await SessionService.logout();
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
          })
        ],
      ),
      body: _page == 0 ? _buildGridMenu() : ListOrderScreen(),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.white,
        color: Colors.orange,
        items: [
          Icon(Icons.home, color: Colors.white),
          Icon(Icons.shopping_cart, color: Colors.white),
        ],
        onTap: (index) => setState(() => _page = index),
      ),
    );
  }

  Widget _buildGridMenu() {
    return GridView.builder(
      padding: EdgeInsets.all(10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
      itemCount: foods.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailFoodScreen(food: foods[index]))),
          child: Card(
            elevation: 4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(foods[index].image, style: TextStyle(fontSize: 50)),
                Text(foods[index].name, style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Rp ${foods[index].price}"),
              ],
            ),
          ),
        );
      },
    );
  }
}