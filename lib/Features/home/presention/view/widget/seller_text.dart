import 'package:bookly/core/theme/styles.dart';
import 'package:flutter/material.dart';

class SellerText extends StatelessWidget {
  const SellerText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 35, left: 30, bottom: 20),
      child: Text("Best Seller",
          style: AppStyle.text20
              .copyWith(fontWeight: FontWeight.bold, fontFamily: "Montserrat")),
    );
  }
}
