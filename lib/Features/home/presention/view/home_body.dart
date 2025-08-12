
import 'package:bookly/Features/home/presention/view/widget/books_list_view.dart';
import 'package:bookly/Features/home/presention/view/widget/categroy_listveiw.dart';
import 'package:bookly/Features/home/presention/view/widget/logo.dart';
import 'package:bookly/Features/home/presention/view/widget/seller_text.dart';
import 'package:flutter/material.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: LogesHome()),
         CategoryListView(),
        SliverToBoxAdapter(child: SellerText()),
         BooksListView()
      ],
    );
  }
}
