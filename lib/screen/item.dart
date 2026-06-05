import 'package:flutter/material.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {

  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "$quantity",
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            OutlinedButton(onPressed: () {
              setState(() {
                quantity += 1;
              });
            }, 
            child: Text("+", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 20),
            OutlinedButton(onPressed: () {
              setState(() {
                quantity -= 1;
              });
            }, 
            child: Text("-", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 20),
            OutlinedButton(onPressed: () {
              setState(() {
                quantity = 1;
              });
            }, 
            child: Text("Reset", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            )
          ],
        ),
      ),
    );
  }
}