import 'package:bookly/Features/home/data/repo/home_repo_imp.dart';
import 'package:bookly/Features/home/presention/manger/cubit/news_books_cubit.dart';
import 'package:bookly/Features/home/presention/manger/featuers_books_state/cubit/featuer_books_cubit.dart';
import 'package:bookly/core/components/service_locator.dart';
import 'package:bookly/core/routes/app_routes.dart';
import 'package:bookly/core/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  setupServiceLocator();
  runApp(const BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
        BlocProvider(
          create: (context) => FeaturedBooksCubit(
            getIt.get<HomeRepoImpl>(),
          )..fetchFeaturedBooks(),
        ),
        BlocProvider(
          create: (context) => NewsBooksCubit(
            getIt.get<HomeRepoImpl>(),
          )..fetchFeatuerNewsBooks(),
        )
      ],
      child:  MaterialApp.router(
        routerConfig: AppRoutes.router,
      
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: AppColors.premiryColor,
        ),
      ));
    
  }
}
