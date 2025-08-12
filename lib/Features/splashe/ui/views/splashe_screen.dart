import 'package:bookly/core/routes/app_routes.dart';
import 'package:bookly/core/theme/styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplasheScreen extends StatefulWidget {
  const SplasheScreen({super.key});

  @override
  State<SplasheScreen> createState() => _SplasheScreenState();
}

class _SplasheScreenState extends State<SplasheScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> textAinmation;

  @override
  void initState() {
    super.initState();
    starAnimation();
    goToHome();
  }

  goToHome() {
    Future.delayed(Duration(seconds: 7), () {
      context.push(AppRoutes.home);
    });
  }

  starAnimation() {
    animationController =
        AnimationController(vsync: this, duration: Duration(seconds: 3));
    textAinmation = Tween<Offset>(
      begin: Offset(-10, 0),
      end: Offset.zero,
    ).animate(animationController);
    animationController.forward();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SlideTransition(
              position: textAinmation,
              child: Text(
                "Read Your Books",
                style: AppStyle.text20
                    .copyWith(fontWeight: FontWeight.bold, fontSize: 30),
                maxLines: 1,
              ),
            )
          ],
        ),
      ),
    );
  }
}
