import 'package:free_books/domain/value_objects/download_result.dart';

abstract class DownloadRepository {
  Future<DownloadResult> download({
    required Uri url,
    required String bookId,
    required BookFormat format,
    void Function(int received, int total)? onProgress,
  });
}
