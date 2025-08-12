import 'package:flutter/material.dart';

class CategroyListveiw extends StatelessWidget {
  const CategroyListveiw(
      {super.key,});
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 10,
          itemBuilder: (context, index) {
            return Image.asset("assets/images/image 4.png");

              
}));}}
           
    
  

