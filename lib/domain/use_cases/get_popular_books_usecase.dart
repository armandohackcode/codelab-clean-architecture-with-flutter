import 'package:free_books/domain/entities/book.dart';
import 'package:free_books/domain/repositories/book_repository.dart';

class GetPopularBooksUseCase {
  final BookRepository repository;
  GetPopularBooksUseCase(this.repository);

  Future<List<Book>> call({int page = 1}) {
    return repository.getPopular();
  }
}
