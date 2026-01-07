import 'package:flutter/material.dart';

class Search extends StatefulWidget {
  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 0, 16, 39),

      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color.fromARGB(255, 0, 16, 39),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            children: [
              SearchBar(
                // constraints: BoxConstraints(maxHeight: 35),
                leading: Icon(
                  Icons.search,
                  color: const Color.fromARGB(255, 0, 3, 34),
                ),
                hintText: 'Rechercher...',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
