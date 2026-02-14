import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Row(
              children: [
                // Search Bar 
                SearchBar(
                  leading: Icon(Icons.search),
                  hintText: 'Poser une question',
                  backgroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 183, 173, 173)),
                ),
                
                // Icon Send
                Icon(Icons.send)
              ],
            ),
          ],
        ),
      ),
    );
  }
}