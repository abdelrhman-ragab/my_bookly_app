import 'package:bookly/Features/home/data/models/books_models/book_model.dart';
import 'package:bookly/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Imagebook extends StatelessWidget {
  const Imagebook({super.key, required this.imageUrl, required this.bookModel,   });

 final String imageUrl;
final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
   

    return GestureDetector(
      onTap: () {
        context.push(AppRoutes.details , extra: bookModel);
      },
      child: AspectRatio(
        aspectRatio: 2.5 / 4,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                fit: BoxFit.fill,
                image: NetworkImage(imageUrl),
              ),
            ),
          ),
        ),
      ),
    );
  }
}