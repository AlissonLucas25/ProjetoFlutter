import '../models/movie.dart';
import '../database/database_helper.dart';

class MovieRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<List<Movie>> getAll() => dbHelper.getMovies();
  Future<void> add(Movie movie) => dbHelper.insertMovie(movie);
  Future<void> update(Movie movie) => dbHelper.updateMovie(movie);
  Future<void> delete(int id) => dbHelper.deleteMovie(id);
}
