import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:free_books/ui/blocs/books/popular_books_cubit.dart';
import 'package:free_books/ui/blocs/books/search_books_cubit.dart';
import 'package:free_books/ui/widgets/cards/card_horizontal.dart';

class SearchResults extends StatelessWidget {
  const SearchResults({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBooksCubit, BooksState>(
      builder: (context, state) {
        if (state is BooksLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is BooksError) {
          return Center(child: Text(state.message));
        }
        if (state is BooksLoaded && state.items.isNotEmpty) {
          return ListView.builder(
            itemCount: state.items.length,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            itemBuilder: (_, i) => CardHorizontal(book: state.items[i]),
          );
        }
        return const Center(child: Text('No results'));
      },
    );
  }
}
