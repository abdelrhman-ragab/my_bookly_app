import 'package:bookly/Features/home/presention/manger/featuers_books_state/cubit/featuer_books_cubit.dart';
import 'package:bookly/Features/home/presention/manger/featuers_books_state/cubit/featuer_books_state.dart';
import 'package:bookly/Features/home/presention/view/widget/books_list_view.dart';
import 'package:bookly/Features/home/presention/view/widget/views_books.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bookly/Features/home/data/models/books_models/book_model.dart';
import 'package:bookly/core/theme/styles.dart';
import 'package:bookly/core/theme/colors.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailsScreen extends StatelessWidget {
  final BookModel bookModel;

  const DetailsScreen({super.key, required this.bookModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
        builder: (context, state) {
          if (state is FeaturedBooksSuccess ) {
            
    
            return CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    children: [
                      // ... (الكود القديم بتاعك بس بدل bookModel استعمل book)
                      Padding(
                        padding: const EdgeInsets.only(top: 50),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: IconButton(
                                icon: Icon(Icons.close),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 20),
                              child: Icon(Icons.shopping_cart),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 40),
                        height: 259,
                        width: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                            image: DecorationImage(
                              
                                image: NetworkImage(
                                    bookModel.volumeInfo.imageLinks?.thumbnail ?? ""))),
                      ),
                      Text(
                        bookModel.volumeInfo.title ?? "",
                        style: AppStyle.text20.copyWith(
                          fontFamily: "Segoe UI",
                          fontWeight: FontWeight.w400,
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        bookModel.volumeInfo.authors?.join(", ") ?? "",
                        style: AppStyle.text20.copyWith(
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(color: Colors.amber, Icons.star),
                          Text(
                            ("4.8"),
                            style: AppStyle.text20.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                              fontFamily: "Montserrat",
                            ),
                          ),
                          Text(
                            ("(2431)"),
                            style: AppStyle.text20.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              fontFamily: "Montserrat",
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            height: 50,
                            width: 300,
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    color: Colors.white,
                                    alignment: Alignment.center,
                                    child: Text(
                                      bookModel.saleInfo?.saleability ?? "N/A",
                                      style: AppStyle.text20.copyWith(
                                        fontSize: 15,
                                          fontFamily: "Montserrat",
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black),
                                    ),
                                  ),
                                ),
                               Expanded(
  child: GestureDetector(
    onTap: () async {
      final Uri _url = Uri.parse(bookModel.volumeInfo.previewLink ?? '');
      if (await canLaunchUrl(_url)) {
       await launchUrl(_url);
      }
    },
    child: Container(
      color: AppColors.seconedColor,
      alignment: Alignment.center,
      child: Text(
        "Free preview",
        style: AppStyle.text20.copyWith(
          fontFamily: "Segoe UI",
          fontWeight: FontWeight.w400,
          fontSize: 16,
        ),
      ),
    ),
  ),
),

                                
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 35, left: 30, bottom: 20),
                        child: SizedBox(
                          width: double.infinity,
                          child: Text(
                              textAlign: TextAlign.left,
                              "You can also like",
                              style: AppStyle.text20.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  fontFamily: "Montserrat")),
                        ),
                      ),
                     BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
  builder: (context, state) {
    if (state is FeaturedBooksSuccess) {
      return BooksImagesListView(books: state.books);
    } else if (state is FeaturedBooksFailure) {
      return Center(child: Text(state.errMessage));
    } else {
      return Center(child: CircularProgressIndicator());
    }
  },
) // لو عندك ويدجت لعرض كتب مقترحة (Viewlistbooks)
                    
                    ],
                  ),
                ),
              ],
            );
          } else if (state is FeaturedBooksLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is FeaturedBooksFailure) {
            return Center(child: Text("Error: ${state.errMessage}"));
          } else {
            return SizedBox.shrink();
          }
        },
      ),
    );
  }
}