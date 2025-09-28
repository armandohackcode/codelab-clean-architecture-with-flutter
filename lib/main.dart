import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:free_books/core/di/service_locator.dart';
import 'package:free_books/core/routes/app_router.dart';
import 'package:free_books/core/theme/app_theme.dart';
import 'package:free_books/ui/blocs/books/popular_books_cubit.dart';
import 'package:free_books/ui/blocs/books/recommended_books_cubit.dart';
import 'package:free_books/ui/blocs/books/search_books_cubit.dart';
import 'package:free_books/ui/blocs/download/download_cubit.dart';
import 'package:free_books/ui/blocs/simple_bloc.dart';

void main() {
  Bloc.observer = SimpleBlocObserver();
  setupLocator();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<PopularBooksCubit>()),
        BlocProvider(create: (context) => sl<RecommendedBooksCubit>()),
        BlocProvider(create: (context) => sl<SearchBooksCubit>()),
        BlocProvider(create: (context) => sl<DownloadCubit>()),
        BlocProvider(create: (context) => sl<AppRouterCubit>()),
      ],
      child: Builder(
        builder: (context) {
          return MaterialApp.router(
            theme: AppTheme.getTheme(),
            routerConfig: context.watch<AppRouterCubit>().state,
          );
        },
      ),
    );
  }
}
