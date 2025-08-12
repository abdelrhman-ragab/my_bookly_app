import 'package:flutter/material.dart';

class CustomSearch extends StatelessWidget {
  const CustomSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TextField(
        decoration: InputDecoration(
            hintText: "Search",
            suffixIcon: IconButton(onPressed: () {}, icon: Icon(Icons.search))),
      ),
    );
  }
}
