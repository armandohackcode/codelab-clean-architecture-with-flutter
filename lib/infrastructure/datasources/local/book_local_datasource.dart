import 'package:free_books/infrastructure/models/book_model.dart';

abstract class BookLocalDataSource {
  Future<List<BookModel>> getRecommended();

  Future<List<BookModel>> getPopular();

  Future<List<BookModel>> search({required String query, int page = 1});
}
