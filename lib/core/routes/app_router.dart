import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:free_books/domain/value_objects/book_reader_arg.dart';
import 'package:free_books/ui/widgets/fallbacks/bad_route_page.dart';
import 'package:free_books/ui/widgets/fallbacks/not_found_page.dart';
import 'package:go_router/go_router.dart';

import 'package:free_books/domain/entities/book.dart';
import 'package:free_books/ui/screens/splash_screen.dart';
import 'package:free_books/ui/screens/home.dart';
import 'package:free_books/ui/screens/book_detail.dart';
import 'package:free_books/ui/screens/book_reader.dart';

enum AppRoute { splash, home, bookDetail, bookReader }

extension AppRoutePath on AppRoute {
  String get path => switch (this) {
    AppRoute.splash => '/splash',
    AppRoute.home => '/',
    AppRoute.bookDetail => '/book-detail',
    AppRoute.bookReader => '/book-reader',
  };
}

class AppRouterCubit extends Cubit<GoRouter> {
  AppRouterCubit() : super(_buildRouter());

  static GoRouter _buildRouter() {
    return GoRouter(
      initialLocation: AppRoute.home.path,
      routes: [
        GoRoute(
          path: AppRoute.splash.path,
          name: AppRoute.splash.name,
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: AppRoute.home.path,
          name: AppRoute.home.name,
          builder: (context, state) => const Home(),
        ),
        GoRoute(
          path: AppRoute.bookDetail.path,
          name: AppRoute.bookDetail.name,
          builder: (context, state) {
            final book = state.extra as Book?;
            if (book == null) {
              return const BadRoutePage('Missing "Book" in `extra`.');
            }
            return BookDetail(book: book);
          },
        ),
        GoRoute(
          path: AppRoute.bookReader.path,
          name: AppRoute.bookReader.name,
          builder: (context, state) {
            final extra = state.extra;
            if (extra is BookReaderArgs) {
              return BookReader(title: extra.title, localFile: extra.pathFile);
            }
            final qp = state.uri.queryParameters;
            final title = qp['title'] ?? 'Untitled';
            final filePath = qp['filePath'];
            if (filePath == null || filePath.isEmpty) {
              return const BadRoutePage('Missing query param "filePath".');
            }
            return BookReader(title: title, localFile: filePath);
          },
        ),
      ],
      errorBuilder: (context, state) =>
          NotFoundPage(message: state.error?.toString()),
    );
  }

  void goBack() => state.pop();
  void goHome() => state.go(AppRoute.home.path);
}
