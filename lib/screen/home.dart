import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: TextButton(
              style: TextButton.styleFrom( 
                foregroundColor: Colors.red, 
              ),
              onPressed: () {
                print("Button click");
              },
              child: Text(
                "Text",
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SizedBox(height: 10),
          FilledButton(
            style: FilledButton.styleFrom(
              side: BorderSide(
                color: Colors.black,
                width: 3,
              ),
              backgroundColor: Colors.red,
              foregroundColor: Colors.black
            ),
            onPressed: () {
              print("Button click");
            },
            child: Text(
              "Filled",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 10),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
               side: BorderSide(
                color: Colors.black,
                width: 3,
              ),
              // backgroundColor: Colors.pink[400],
              foregroundColor: const Color.fromARGB(144, 87, 1, 37)
            ),
            onPressed: () {},
            child: Text(
              "Outline",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              side: BorderSide(
                color: Colors.black,
                width: 3,
              ),
              backgroundColor: Colors.purple,
              foregroundColor: Colors.white,
            ),
            onPressed: () {},
            child: Text(
              "Elevated",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
