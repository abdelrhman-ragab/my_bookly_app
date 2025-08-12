import 'package:bookly/Features/home/presention/manger/featuers_books_state/cubit/featuer_books_cubit.dart';
import 'package:bookly/Features/home/presention/manger/featuers_books_state/cubit/featuer_books_state.dart';
import 'package:bookly/Features/home/presention/view/widget/customs_books.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bookly/Features/home/presention/view/widget/customs_books.dart';

class BooksListView extends StatelessWidget {
  const BooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
      builder: (context, state) {
        if (state is FeaturedBooksSuccess) {
          return SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: BooksSeller(bookModel: state.books[index],),
                );
              },
              childCount: state.books.length,
            ),
          );
        } else if (state is FeaturedBooksFailure) {
          return SliverToBoxAdapter(
            child: Center(
              child: Text(
                state.errMessage,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          );
        } else {
          return const SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
  }
}
// import 'package:bookly/Features/home/presention/view/widget/customs_books.dart';
// import 'package:flutter/material.dart';

// class BooksListView extends StatelessWidget {
//   const BooksListView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SliverList(
//       delegate: SliverChildBuilderDelegate(
//         (context, index) {
//           return Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8.0),
//             child: BooksSeller(),
//           );
//         },
//         childCount: 10, // عدد الكتب المعروضة
//       ),
//     );
//   }
// }