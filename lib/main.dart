import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import 'data/datasources/tmdb_api_service.dart';
import 'data/datasources/user_library_service.dart'; // Import this
import 'data/repositories/movie_repository_impl.dart';
import 'domain/usecases/get_popular_movies.dart';
import 'domain/usecases/search_movies.dart';
import 'presentation/providers/movie_provider.dart';
import 'presentation/providers/user_library_provider.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  // Dependency Injection Setup
  final apiService = TmdbApiService();
  final repository = MovieRepositoryImpl(apiService);
  final getPopularMovies = GetPopularMovies(repository);
  final searchMovies = SearchMovies(repository);
  final userLibraryService = UserLibraryService(); // Create instance

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => MovieProvider(
            getPopularMovies: getPopularMovies,
            searchMovies: searchMovies,
          )..loadPopularMovies(),
        ),
        ChangeNotifierProvider(
          create: (_) => UserLibraryProvider(userLibraryService),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Discovery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFE50914), // Netflix Red-ish
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFFE50914),
          secondary: const Color(0xFFB81D24),
          surface: const Color(0xFF1E1E1E),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme).apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
