import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../data/di.dart';
import '../../../domain/entities/movie.dart';
import '../bloc/movie_detail_bloc.dart';
import '../bloc/movie_detail_event.dart';
import '../widgets/get_ticket.dart';
import '../widgets/review_list.dart';

class MovieDetailPage extends StatelessWidget {
  final MovieEntity movie;

  const MovieDetailPage({super.key, required this.movie});

  Future<void> _launchTrailer(BuildContext context, String? url) async {
    if (url != null && await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          MovieDetailBloc(reviewRepository: DataModule.reviewRepository)
            ..add(LoadMovieReviewsEvent(movieId: movie.id)),
      child: Scaffold(
        appBar: AppBar(
          title: Text(movie.title),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                movie.posterUrl!,
                fit: BoxFit.cover,
                color: const Color.fromARGB(157, 0, 0, 0),
                colorBlendMode: BlendMode.darken,
              ),
            ),
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                16,
                kToolbarHeight + 40,
                16,
                120,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(movie.posterUrl!, width: 100),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movie.title,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6.0,
                              runSpacing: 4.0,
                              children: movie.genres
                                  .map(
                                    (genre) => Chip(
                                      label: Text(genre, style: const TextStyle(fontSize: 14, color: Colors.black)),
                                      backgroundColor: Colors.white24,
                                      labelStyle: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                      padding: EdgeInsets.zero,
                                    ),
                                  )
                                  .toList(),
                            ),
                            const SizedBox(height: 8),
                            Chip(
                              label: Text(
                                movie.status == MovieStatus.nowShowing
                                    ? 'Now Showing'
                                    : movie.status == MovieStatus.comingSoon
                                    ? 'Coming Soon'
                                    : 'Ended',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              backgroundColor:
                                  movie.status == MovieStatus.nowShowing
                                  ? Colors.redAccent
                                  : Colors.blueGrey,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    movie.description ?? 'No description available.',
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    "Cast",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    movie.cast.join(', '),
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 24),

                  if (movie.trailerUrl != null && movie.trailerUrl!.isNotEmpty)
                    Center(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.play_arrow, color: Colors.white),
                        label: const Text(
                          "Watch Trailer",
                          style: TextStyle(color: Colors.white),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.white54),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                        onPressed: () =>
                            _launchTrailer(context, movie.trailerUrl),
                      ),
                    ),
                  const SizedBox(height: 24),

                  // --- REVIEWS ---
                  const Text(
                    "Reviews",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const ReviewList(),
                ],
              ),
            ),
            GetTicketsButton(movie: movie),
          ],
        ),
      ),
    );
  }
}
