import '../models/movie.dart';
import '../repositories/movie_repository.dart';

class MovieController {
  final repository = MovieRepository();

  Future<List<Movie>> fetchMovies() => repository.getAll();
  Future<void> addMovie(Movie movie) => repository.add(movie);
  Future<void> updateMovie(Movie movie) => repository.update(movie);
  Future<void> deleteMovie(int id) => repository.delete(id);
}
