import 'package:flutter/material.dart';

class Rechercher extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.history))],
      ),
      backgroundColor: Color.fromARGB(255, 0, 16, 39),
      body: ListView(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 30, left: 10, right: 10, bottom: 30),
            child: Hero(
              tag: "recherche",
              child: SearchBar(
                onChanged: (value) => Text(''),
                hintText: 'Rechercher...',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
