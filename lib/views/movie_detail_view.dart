import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../models/movie.dart';

class MovieDetailView extends StatelessWidget {
  final Movie movie;

  const MovieDetailView({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                movie.imageUrl,
                width: 200,
                height: 300,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, size: 100),
              ),
            ),
            const SizedBox(height: 16),
            Text('Título: ${movie.title}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Gênero: ${movie.genre}', style: const TextStyle(fontSize: 16)),
            Text('Faixa Etária: ${movie.ageRating}', style: const TextStyle(fontSize: 16)),
            Text('Duração: ${movie.duration}', style: const TextStyle(fontSize: 16)),
            Text('Ano: ${movie.year}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Pontuação:', style: TextStyle(fontSize: 16)),
                const SizedBox(width: 8),
                RatingBarIndicator(
                  rating: movie.rating,
                  itemCount: 5,
                  itemSize: 24.0,
                  itemBuilder: (_, __) => const Icon(Icons.star, color: Colors.amber),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Descrição:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(movie.description, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
