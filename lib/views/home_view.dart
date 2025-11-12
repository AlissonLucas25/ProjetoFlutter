import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../controllers/movie_controller.dart';
import '../models/movie.dart';
import 'movie_form_view.dart';
import 'movie_detail_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final MovieController controller = MovieController();
  List<Movie> movies = [];

  List<Movie> _filteredMovies = [];
  bool _isSearching = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadMovies();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadMovies() async {
    final data = await controller.fetchMovies();
    setState(() {
      movies = data;
      _filterMovies(_searchQuery);
    });
  }

  void _filterMovies(String query) {
    final lowerCaseQuery = query.toLowerCase();
    setState(() {
      _searchQuery = query;
      _filteredMovies = movies.where((movie) {
        return movie.title.toLowerCase().contains(lowerCaseQuery);
      }).toList();
    });
  }

  void _showGroupAlert() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Grupo:'),
        content: const Text('Alisson Lucas\nJarlis de Souza\nMatheus Henrique'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    if (_isSearching) {
      return AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            setState(() {
              _isSearching = false;
              _searchController.clear();
              _filterMovies('');
            });
          },
        ),
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Pesquisar filme...',
            border: InputBorder.none,

            hintStyle: TextStyle(color: Colors.black54),
          ),

          style: const TextStyle(color: Colors.black),
          onChanged: _filterMovies,
        ),
        actions: [
          IconButton(
            onPressed: () {
              _searchController.clear();
              _filterMovies('');
            },
            icon: const Icon(Icons.clear),
          ),
        ],
      );
    } else {
      return AppBar(
        backgroundColor: Colors.lightBlue[900],
        title: const Text('Filmes Cadastrados'),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _isSearching = true;
              });
            },
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: _showGroupAlert,
            icon: const Icon(Icons.info_outline),
          ),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: ListView.builder(
        itemCount: _filteredMovies.length,
        itemBuilder: (context, index) {
          final movie = _filteredMovies[index];
          return Dismissible(
            key: Key(movie.id.toString()),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red[600],
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(
                Icons.delete,
                color: Colors.white,
                size: 40,
              ),
            ),
            onDismissed: (_) async {
              await controller.deleteMovie(movie.id!);
              _loadMovies();
            },
            child: ListTile(
              leading: Image.network(
                movie.imageUrl,
                width: 50,
                height: 80,
                fit: BoxFit.cover,
              ),
              title: Text(movie.title),
              subtitle: RatingBarIndicator(
                rating: movie.rating,
                itemCount: 5,
                itemSize: 20.0,
                itemBuilder: (_, __) =>
                const Icon(Icons.star, color: Colors.amber),
              ),
              onTap: () async {
                final option = await showMenu(
                  context: context,
                  position:
                  const RelativeRect.fromLTRB(100, 100, 100, 100),
                  items: [
                    const PopupMenuItem(
                      value: 'view',
                      child: Text('Exibir Dados'),
                    ),
                    const PopupMenuItem(
                      value: 'edit',
                      child: Text('Alterar'),
                    ),
                  ],
                );
                if (option == 'view') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MovieDetailView(movie: movie),
                    ),
                  );
                } else if (option == 'edit') {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MovieFormView(movie: movie),
                    ),
                  );
                  _loadMovies();
                }
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MovieFormView()),
          );
          _loadMovies();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

