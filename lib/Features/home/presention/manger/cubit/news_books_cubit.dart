import 'package:bloc/bloc.dart';
import 'package:bookly/Features/home/data/models/books_models/book_model.dart';
import 'package:bookly/Features/home/data/repo/home_repo.dart';
import 'package:meta/meta.dart';

part 'news_books_state.dart';

class NewsBooksCubit extends Cubit<NewsBooksState> {
  NewsBooksCubit(this.homeRepo) : super(NewsBooksInitial());
  final HomeRepo homeRepo;
  Future<void>fetchFeatuerNewsBooks()async{
    emit(FeatuerBooksLoding());
    var result = await homeRepo.fetchNewsetBooks();
   result.fold((Failure){
    emit(FeatuerBooksFailure(Failure.errMessage));
   }, (books){
emit(FeatuerBooksSuccess(books));
   });
   
  }
}
