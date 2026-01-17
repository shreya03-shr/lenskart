import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/movie.dart';
import '../../data/datasources/tmdb_api_service.dart';
import '../providers/user_library_provider.dart';
import '../widgets/movie_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // Simple cache-like behavior for this screen
  Future<List<Movie>>? _moviesFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadMovies();
  }

  void _loadMovies() {
    final provider = context.watch<UserLibraryProvider>();
    final ids = provider.favoriteIds;
    
    // In a real app we'd use a Repository/UseCase that accepts a list of IDs.
    // Here we just parallel fetch.
    _moviesFuture = Future.wait(
      ids.map((id) => TmdbApiService().getMovieDetail(int.parse(id))),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Favorites')),
      body: Consumer<UserLibraryProvider>(
        builder: (context, provider, _) {
          if (provider.favoriteIds.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('No favorites yet', style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }

          return FutureBuilder<List<Movie>>(
            future: _moviesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error loading favorites: ${snapshot.error}'));
              }
              
              final movies = snapshot.data ?? [];
              
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: movies.length,
                itemBuilder: (context, index) {
                  return MovieCard(movie: movies[index]);
                },
              );
            },
          );
        },
      ),
    );
  }
}
