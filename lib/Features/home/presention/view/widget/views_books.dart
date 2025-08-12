import 'package:flutter/material.dart';
import 'package:bookly/Features/home/data/models/books_models/book_model.dart';

class BooksImagesListView extends StatelessWidget {
  final List<BookModel> books;

  const BooksImagesListView({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,  // ارتفاع الlistview (حسب حجم الصور)
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          final imageUrl = book.volumeInfo.imageLinks?.thumbnail ?? '';

          return Container(
            width: 100,  // عرض كل صورة
            margin: EdgeInsets.symmetric(horizontal: 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: imageUrl.isNotEmpty
                  ? Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      color: Colors.grey[300],
                      child: Icon(Icons.book, size: 50, color: Colors.grey),
                    ),
            ),
          );
        },
      ),
    );
  }
}
