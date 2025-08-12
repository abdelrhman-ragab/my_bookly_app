import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: TextfieldItem()),
          Expanded(child: Text("asd"))
        ],
      )),
    );
  }
}

class TextfieldItem extends StatelessWidget {
  const TextfieldItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
      child: TextField(
        decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Search",
            suffixIcon: Icon(Icons.search)),
      ),
    );
  }
}
// class ResultBestSeller extends StatelessWidget {
//   const ResultBestSeller({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return
//   }
// }
