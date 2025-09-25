import 'package:free_books/domain/entities/book.dart';

abstract class BookRepository {
  Future<List<Book>> getRecommended();
  Future<List<Book>> getPopular();
  Future<List<Book>> search({required String query, int page = 1});
}
