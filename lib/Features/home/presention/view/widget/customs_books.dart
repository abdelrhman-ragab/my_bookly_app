import 'package:bookly/Features/home/data/models/books_models/book_model.dart';
import 'package:bookly/core/routes/app_routes.dart';
import 'package:bookly/core/theme/styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bookly/Features/home/presention/view/widget/customs_books.dart';

class BooksSeller extends StatelessWidget {
  const BooksSeller({super.key, required this.bookModel, });
  final BookModel bookModel;
    
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(AppRoutes.details , extra: bookModel);
      },
      child: Container(
        height: 130,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
           
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                
                 bookModel.volumeInfo.imageLinks?.thumbnail ?? '',
                height: 110,
                width: 70,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 110,
                    width: 70,
                    color: Colors.grey[300],
                    child: const Icon(Icons.book, color: Colors.grey),
                  );
                },
              ),
            ),
            
            const SizedBox(width: 16),
            
            // تفاصيل الكتاب
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // عنوان الكتاب
                  Text(
                  "${bookModel.volumeInfo.title??""}",  // bookModel.volumeInfo.title ?? 'No Title',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyle.text20.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      fontFamily: "Montserrat",
                    ),
                  ),
                  
                  const SizedBox(height: 4),
                  
                  // المؤلف
                  Text(
                  "${bookModel.volumeInfo.authors}",
                   
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyle.text20.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontFamily: "Segoe UI",
                    ),
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // التقييم والسعر
                  Row(
                    children: [
                      // التقييم
                   //   if (bookModel.volumeInfo.averageRating != null)
                    ...[
                        const Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "${bookModel.volumeInfo.averageRating??""}",
                         // bookModel.volumeInfo.averageRating.toString(),
                          style: AppStyle.text20.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            fontFamily: "Montserrat",
                          ),
                        ),
                        const SizedBox(width: 8),
                      //  if (bookModel.volumeInfo.ratingsCount != null)
                          Text(
                            "${bookModel.volumeInfo.ratingsCount??""}",
                            //'(${bookModel.volumeInfo.ratingsCount})',
                            style: AppStyle.text20.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Colors.grey[600],
                              fontFamily: "Montserrat",
                            ),
                          ),
                      
                        Text(
                          ' Rating',
                          style: AppStyle.text20.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontFamily: "Montserrat",
                          ),
                        ), 
                      ],
                      
                      const Spacer(),
                      
                      // يمكنك إضافة السعر هنا إذا توفر
                      Text(
                        'Free',
                        style: AppStyle.text20.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.green,
                          fontFamily: "Montserrat",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        )));
  }}
     


