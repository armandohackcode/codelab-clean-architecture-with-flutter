import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:free_books/core/routes/app_router.dart';
import 'package:free_books/core/theme/app_colors.dart';
import 'package:free_books/domain/entities/book.dart';
import 'package:free_books/domain/value_objects/book_reader_arg.dart';
import 'package:free_books/domain/value_objects/download_result.dart';
import 'package:free_books/ui/blocs/download/download_cubit.dart';
import 'package:free_books/ui/widgets/buttons/custom_button.dart';
import 'package:free_books/ui/widgets/buttons/custom_icon_button.dart';
import 'package:free_books/ui/widgets/fallbacks/cover_fallback.dart';
import 'package:free_books/ui/widgets/typography/custom_text.dart';
import 'package:go_router/go_router.dart';

class BookDetail extends StatelessWidget {
  const BookDetail({super.key, required this.book});
  final Book book;

  @override
  Widget build(BuildContext context) {
    final cover = book.formats.imageJpeg;
    final hasCover =
        cover.isNotEmpty && (Uri.tryParse(cover)?.hasScheme ?? false);

    final authors = book.authors.isNotEmpty
        ? book.authors.map((e) => e.name ?? 'Unknown').join('\n')
        : 'Unknown';

    final shelves = book.bookshelves.isNotEmpty
        ? book.bookshelves.map((e) => e.replaceAll('Category: ', '')).join('\n')
        : 'N/A';

    final summary = book.summaries.isNotEmpty
        ? book.summaries.join('\n\n')
        : 'N/A';

    final epubUrl = book.formats.applicationEpubZip ?? '';
    final canDownload = epubUrl.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Book Detail')),
      body: BlocListener<DownloadCubit, DownloadState>(
        listenWhen: (prev, next) => next is DownloadFailure,
        listener: (context, state) {
          if (state is DownloadFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Container(
                padding: const EdgeInsets.all(10),
                width: MediaQuery.sizeOf(context).width,
                height: MediaQuery.sizeOf(context).height * 0.3,
                color: AppColors.cardColor,
                child: hasCover
                    ? Image.network(
                        cover,
                        width: 400,
                        height: 400,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const CoverFallback(),
                      )
                    : const CoverFallback(),
              ),

              Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText.title(book.title),
                    const SizedBox(height: 10),
                    CustomText.normal(authors),
                    const SizedBox(height: 16),
                    CustomText.subTitle('Genres'),
                    const SizedBox(height: 6),
                    CustomText.normal(shelves),
                    const SizedBox(height: 16),
                    CustomText.subTitle('Summary'),
                    const SizedBox(height: 6),
                    CustomText.normal(summary),
                    const SizedBox(height: 20),
                    Center(
                      child: _LoadButtons(
                        canDownload: canDownload,
                        epubUrl: epubUrl,
                        book: book,
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadButtons extends StatelessWidget {
  const _LoadButtons({
    required this.canDownload,
    required this.epubUrl,
    required this.book,
  });

  final bool canDownload;
  final String epubUrl;
  final Book book;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DownloadCubit, DownloadState>(
      builder: (context, state) {
        final isDownloading = state is DownloadInProgress;
        final percent = state is DownloadInProgress ? state.percent : 0.0;

        if (isDownloading) {
          return Column(
            children: [
              const Center(child: CircularProgressIndicator()),
              const SizedBox(height: 8),
              Text('Download: ${percent.toStringAsFixed(0)}%'),
            ],
          );
        }
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomButton(
              label: 'Read Book',
              onPressed: !canDownload
                  ? null
                  : () async {
                      final cubit = context.read<DownloadCubit>();
                      await cubit.download(
                        url: epubUrl,
                        bookId: book.id.toString(),
                        chosen: BookFormat.epub,
                      );

                      final s = cubit.state;
                      if (context.mounted && s is DownloadSuccess) {
                        context.pushNamed(
                          AppRoute.bookReader.name,
                          extra: BookReaderArgs(book.title, s.file.path),
                        );
                      }
                    },
            ),
            const SizedBox(height: 10),
            CustomIconButton(
              icon: const Icon(Icons.download),
              label: 'Download',
              onPressed: !canDownload
                  ? null
                  : () async {
                      final cubit = context.read<DownloadCubit>();
                      await cubit.download(
                        url: epubUrl,
                        bookId: book.id.toString(),
                        chosen: BookFormat.epub,
                      );

                      final s = cubit.state;
                      if (context.mounted && s is DownloadSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Downloaded: ${s.file.path}')),
                        );
                      }
                    },
            ),
          ],
        );
      },
    );
  }
}
