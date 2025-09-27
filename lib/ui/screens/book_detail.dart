import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:free_books/core/di/service_locator.dart';
import 'package:free_books/domain/entities/book.dart';
import 'package:free_books/domain/value_objects/download_result.dart'; // BookFormat
import 'package:free_books/ui/blocs/download/download_cubit.dart';
import 'package:free_books/ui/screens/book_reader.dart';

class BookDetail extends StatelessWidget {
  const BookDetail({super.key, required this.book});
  final Book book;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DownloadCubit>(),
      child: _BookDetailView(book: book),
    );
  }
}

class _BookDetailView extends StatelessWidget {
  const _BookDetailView({required this.book});
  final Book book;

  @override
  Widget build(BuildContext context) {
    final cover = book.formats.imageJpeg.trim();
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
              // Cover
              Container(
                padding: const EdgeInsets.all(10),
                width: MediaQuery.sizeOf(context).width,
                height: MediaQuery.sizeOf(context).height * 0.3,
                color: const Color(0xffEDEEEE),
                child: hasCover
                    ? Image.network(
                        cover,
                        width: 400,
                        height: 400,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const _CoverFallback(),
                      )
                    : const _CoverFallback(),
              ),

              // Info
              Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      authors,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),

                    const SizedBox(height: 16),
                    Text(
                      'Genres',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(shelves),

                    const SizedBox(height: 16),
                    Text(
                      'Summary',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(summary),

                    const SizedBox(height: 20),

                    BlocBuilder<DownloadCubit, DownloadState>(
                      builder: (context, state) {
                        final downloading = state is DownloadInProgress;
                        final percent = state is DownloadInProgress
                            ? state.percent
                            : 0.0;

                        if (downloading) {
                          return Column(
                            children: [
                              const Center(child: CircularProgressIndicator()),
                              const SizedBox(height: 8),
                              Text('download: ${percent.toStringAsFixed(0)}%'),
                            ],
                          );
                        }

                        return Column(
                          children: [
                            Center(
                              child: ElevatedButton(
                                onPressed: !canDownload
                                    ? null
                                    : () async {
                                        final cubit = context
                                            .read<DownloadCubit>();
                                        await cubit.download(
                                          url: epubUrl,
                                          bookId: book.id.toString(),
                                          chosen: BookFormat.epub,
                                        );

                                        final s = cubit.state;
                                        if (context.mounted &&
                                            s is DownloadSuccess) {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => BookReader(
                                                title: book.title,
                                                localFile: s.file,
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                  minimumSize: const Size(300, 50),
                                ),
                                child: const Text('Read Book'),
                              ),
                            ),
                            const SizedBox(height: 10),

                            Center(
                              child: ElevatedButton.icon(
                                onPressed: !canDownload
                                    ? null
                                    : () async {
                                        final cubit = context
                                            .read<DownloadCubit>();
                                        await cubit.download(
                                          url: epubUrl,
                                          bookId: book.id.toString(),
                                          chosen: BookFormat.epub,
                                        );

                                        final s = cubit.state;
                                        if (context.mounted &&
                                            s is DownloadSuccess) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Downloaded: ${s.file.path}',
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                icon: const Icon(Icons.download),
                                label: const Text('Download'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.lightBlueAccent,
                                  foregroundColor: Colors.white,
                                  minimumSize: const Size(300, 50),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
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

class _CoverFallback extends StatelessWidget {
  const _CoverFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black12,
      alignment: Alignment.center,
      child: const Icon(Icons.book, size: 40),
    );
  }
}
