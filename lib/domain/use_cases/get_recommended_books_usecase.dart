import 'package:free_books/domain/entities/book.dart';
import 'package:free_books/domain/repositories/book_repository.dart';

class GetRecommendedBooksUseCase {
  final BookRepository repository;
  GetRecommendedBooksUseCase(this.repository);

  Future<List<Book>> call({int page = 1}) {
    return repository.getRecommended();
  }
}
