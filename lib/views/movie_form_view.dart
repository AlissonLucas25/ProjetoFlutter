import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../controllers/movie_controller.dart';

class MovieFormView extends StatefulWidget {
  final Movie? movie;

  const MovieFormView({super.key, this.movie});

  @override
  State<MovieFormView> createState() => _MovieFormViewState();
}

class _MovieFormViewState extends State<MovieFormView> {
  final _formKey = GlobalKey<FormState>();
  final _controller = MovieController();

  final _imageUrlController = TextEditingController();
  final _titleController = TextEditingController();
  final _genreController = TextEditingController();
  final _durationController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _yearController = TextEditingController();
  double _rating = 0;
  String _ageRating = 'Livre';

  final List<String> _ages = ['Livre', '10', '12', '14', '16', '18'];

  @override
  void initState() {
    super.initState();
    if (widget.movie != null) {
      final m = widget.movie!;
      _imageUrlController.text = m.imageUrl;
      _titleController.text = m.title;
      _genreController.text = m.genre;
      _durationController.text = m.duration;
      _descriptionController.text = m.description;
      _yearController.text = m.year.toString();
      _rating = m.rating;
      _ageRating = m.ageRating;
    }
  }

  Future<void> _saveMovie() async {
    if (_formKey.currentState!.validate()) {
      final movie = Movie(
        id: widget.movie?.id,
        imageUrl: _imageUrlController.text,
        title: _titleController.text,
        genre: _genreController.text,
        ageRating: _ageRating,
        duration: _durationController.text,
        rating: _rating,
        description: _descriptionController.text,
        year: int.parse(_yearController.text),
      );

      if (widget.movie == null) {
        await _controller.addMovie(movie);
      } else {
        await _controller.updateMovie(movie);
      }

      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.movie != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Informações' : 'Cadastrar Filme'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _imageUrlController,
                decoration: const InputDecoration(labelText: 'URL da Imagem'),
                validator: (v) => v == null || v.isEmpty ? 'Informe a URL da imagem' : null,
              ),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Título'),
                validator: (v) => v == null || v.isEmpty ? 'Informe o título' : null,
              ),
              TextFormField(
                controller: _genreController,
                decoration: const InputDecoration(labelText: 'Gênero'),
                validator: (v) => v == null || v.isEmpty ? 'Informe o gênero' : null,
              ),
              DropdownButtonFormField<String>(
                value: _ageRating,
                items: _ages.map((age) {
                  return DropdownMenuItem(value: age, child: Text('Faixa Etária: $age'));
                }).toList(),
                onChanged: (value) => setState(() => _ageRating = value!),
              ),
              TextFormField(
                controller: _durationController,
                decoration: const InputDecoration(labelText: 'Duração'),
                validator: (v) => v == null || v.isEmpty ? 'Informe a duração ( Minutos )' : null,
              ),
              TextFormField(
                controller: _yearController,
                decoration: const InputDecoration(labelText: 'Ano'),
                keyboardType: TextInputType.number,
                validator: (v) => v == null || v.isEmpty ? 'Informe o ano de lançamento' : null,
              ),
              const SizedBox(height: 12),
              Text('Pontuação: ${_rating.toStringAsFixed(1)}'),
              Slider(
                value: _rating,
                min: 0,
                max: 5,
                divisions: 10,
                label: _rating.toString(),
                onChanged: (val) => setState(() => _rating = val),
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Descrição'),
                minLines: null,
                maxLines: null,
                validator: (v) => v == null || v.isEmpty ? 'Digite a descrição do filme' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: Text(isEditing ? 'Salvar Alterações' : 'Cadastrar'),
                onPressed: _saveMovie,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
