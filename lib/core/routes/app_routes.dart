import 'package:bookly/Features/home/data/models/books_models/book_model.dart';
import 'package:bookly/Features/home/presention/view/home_body.dart';
import 'package:bookly/Features/search/presention/view/search.dart';
import 'package:bookly/Features/splashe/ui/views/splashe_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bookly/Features/home/presention/view/details_home.dart';

class AppRoutes {
  static const String splashe = '/';
  static const String home = '/home';
  static const String details = '/details';
  static const String searchPage = '/search';

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splashe, // استخدام اسم المسار من الكلاس
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.splashe, // استخدام اسم المسار من الكلاس
        builder: (BuildContext context, GoRouterState state) =>
             SplasheScreen(),
      ),
      GoRoute(
        path: AppRoutes.home, // استخدام اسم المسار من الكلاس
        builder: (BuildContext context, GoRouterState state) =>
             HomeBody(),
      ),
      GoRoute(
        path: AppRoutes.details, // استخدام اسم المسار من الكلاس
       builder: (context, state) {
  final bookModel = state.extra;
  if (bookModel == null || bookModel is! BookModel) {
    // مثلا عرض صفحة خطأ أو صفحة فارغة أو رجوع
    return Scaffold(
      body: Center(child: Text('No book data found')),
    );
  }
  return DetailsScreen(bookModel: bookModel);
}),
      GoRoute(
        path: AppRoutes.searchPage,
        builder: (BuildContext context, GoRouterState state) =>
             SearchPage(),
      ),
    ],
  );
}
