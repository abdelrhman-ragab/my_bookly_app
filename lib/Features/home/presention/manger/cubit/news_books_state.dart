part of 'news_books_cubit.dart';

@immutable
sealed class NewsBooksState {}

final class NewsBooksInitial extends NewsBooksState {}
class FeatuerBooksLoding extends NewsBooksState {}
  class FeatuerBooksFailure extends NewsBooksState {
    final String errorMassage;

  FeatuerBooksFailure( this.errorMassage);
  }
   class FeatuerBooksSuccess extends NewsBooksState {
    final List<BookModel>books;

  FeatuerBooksSuccess( this.books);
   }

