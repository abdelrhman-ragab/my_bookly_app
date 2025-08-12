import 'package:bookly/core/resource/assets.dart';
import 'package:bookly/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LogesHome extends StatelessWidget {
  const LogesHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(AssetsImage.loge),
          IconButton(
              onPressed: () {
                context.push(AppRoutes.searchPage);
              },
              icon: Icon(
                Icons.search,
                size: 30,
              ))
        ],
      ),
    );
  }
}
