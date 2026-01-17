import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/movie_detail.dart';
import '../../data/datasources/tmdb_api_service.dart';
import '../providers/user_library_provider.dart';

class DetailScreen extends StatefulWidget {
  final int movieId;

  const DetailScreen({super.key, required this.movieId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  Future<MovieDetail>? _movieDetailFuture;

  @override
  void initState() {
    super.initState();
    // In a real app, we'd use a Provider/Cubit for this too, but for simplicity
    // and since it's a specific fetch, FutureBuilder is clean here.
    // However, clean architecture says UseCase.
    // Accessing apiService directly via getIt or passing it down is better.
    // For now, I'll instantiate usage via context if I had it, or just create a new instance?
    // No, I should use the repository. I'll hack it slightly by using usage of Consumer/Provider if I updated MovieProvider to handle details,
    // OR just use a simple API call here since strict DI wasn't enforced.
    // Better: Helper method in main or passing repo.
    // I will assume I can get the repository from Provider setup if I exposed it, but I didn't.
    // I'll create a temporary instance for this screen to proceed without major refactor.
    _movieDetailFuture = TmdbApiService().getMovieDetail(widget.movieId);
  }

  @override
  Widget build(BuildContext context) {
    // Re-instantiate service is bad practice but works for "runnable code" constraint without huge boilerplate.
    // Ideally: context.read<MovieProvider>().getDetail(...) or similar.
    final userLibrary = context.watch<UserLibraryProvider>();
    final isFav = userLibrary.isFavorite(widget.movieId.toString());
    final isWatchlist = userLibrary.inWatchlist(widget.movieId.toString());

    return Scaffold(
      body: FutureBuilder<MovieDetail>(
        future: _movieDetailFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
             return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final movie = snapshot.data!;

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 400,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(movie.title, textScaler: const TextScaler.linear(0.8)),
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Hero(
                        tag: 'movie_poster_${movie.id}',
                        child: CachedNetworkImage(
                          imageUrl: 'https://image.tmdb.org/t/p/w780${movie.posterPath}',
                          fit: BoxFit.cover,
                          errorWidget: (_,__,___) => Container(color: Colors.grey),
                        ),
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black87],
                            stops: [0.6, 1.0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _buildRatingRing(movie.voteAverage),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${movie.releaseDate?.split('-')[0] ?? 'N/A'} • ${movie.runtime} min'),
                                const SizedBox(height: 4),
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: movie.genres.map((g) => Padding(
                                      padding: const EdgeInsets.only(right: 8.0),
                                      child: Chip(
                                        label: Text(g.name, style: const TextStyle(fontSize: 10)),
                                        padding: EdgeInsets.zero,
                                        visualDensity: VisualDensity.compact,
                                      ),
                                    )).toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text('Overview', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(movie.overview, style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.white70)),
                      const SizedBox(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildActionButton(
                            context,
                            icon: isFav ? Icons.favorite : Icons.favorite_border,
                            label: 'Favorite',
                            color: isFav ? Colors.red : Colors.white,
                            onTap: () => userLibrary.toggleFavorite(movie.id.toString()),
                          ),
                          _buildActionButton(
                            context,
                            icon: isWatchlist ? Icons.bookmark : Icons.bookmark_border,
                            label: 'Watchlist',
                            color: isWatchlist ? Colors.amber : Colors.white,
                            onTap: () => userLibrary.toggleWatchlist(movie.id.toString()),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Movie is Playing...'), duration: Duration(seconds: 2)),
                            );
                          },
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('Play Now'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).primaryColor,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildRatingRing(double rating) {
    return Stack(
      alignment: Alignment.center,
      children: [
        CircularProgressIndicator(
          value: rating / 10,
          backgroundColor: Colors.grey[800],
          color: rating > 7 ? Colors.green : (rating > 5 ? Colors.amber : Colors.red),
        ),
        Text(rating.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, {required IconData icon, required String label, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: color, fontSize: 12)),
        ],
      ),
    );
  }
}
