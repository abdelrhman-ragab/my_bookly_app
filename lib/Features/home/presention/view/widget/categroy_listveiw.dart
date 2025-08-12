import 'package:bookly/Features/home/presention/manger/featuers_books_state/cubit/featuer_books_cubit.dart';
import 'package:bookly/Features/home/presention/manger/featuers_books_state/cubit/featuer_books_state.dart';
import 'package:bookly/Features/home/presention/view/widget/custom_error_message.dart';
import 'package:bookly/Features/home/presention/view/widget/image_books.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryListView extends StatelessWidget {
  const CategoryListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
      builder: (context, state) {
        if (state is FeaturedBooksSuccess) {
          return SliverToBoxAdapter(
            child: SizedBox(
              height: 220,
              child: ListView.builder(
                itemCount: state.books.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Imagebook(
                    bookModel:state.books[index] ,
                    imageUrl: state.books[index].volumeInfo.imageLinks!.thumbnail,
                  );
                },
              ),
            ),
          );
        } else if (state is FeaturedBooksFailure) {
          return SliverToBoxAdapter(
            child: SizedBox(
              height: 220,
              child: CustomErrorMessage(errMessage: state.errMessage),
            ),
          );
        } else {
          return const SliverToBoxAdapter(
            child: SizedBox(
              height: 220,
              child: Center(child: CircularProgressIndicator()),
            ),
          );
        }
      },
    );
  }
}
