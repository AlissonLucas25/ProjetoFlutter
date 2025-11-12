// main.dart

import 'package:flutter/material.dart';
import 'views/home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Escolha a cor seed exatamente como quer que seja o "principal"
    final Color seedColor = Colors.blue.shade300;

    // Gera a ColorScheme a partir da seed
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.light,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cadastro de Filmes',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,

        // Força o AppBar a usar a cor primary (garante que não herde alguma surfaceVariant lilás)
        appBarTheme: AppBarTheme(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          centerTitle: true,
          elevation: 0,
        ),

        // Cor de fundo do Scaffold (padrão do app)
        scaffoldBackgroundColor: colorScheme.background,

        // FAB com a cor primary
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
        ),

        // Botões elevados padronizados
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: colorScheme.primary,
            foregroundColor: colorScheme.onPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        // InputDecoration (TextFormField / TextField) - underline e label
        inputDecorationTheme: InputDecorationTheme(
          floatingLabelStyle: TextStyle(color: colorScheme.primary),
          labelStyle: TextStyle(color: colorScheme.onSurface),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: colorScheme.outline),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: colorScheme.primary, width: 2),
          ),
        ),

        // Opcional: cursor e seleção de texto
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: colorScheme.primary,
          selectionColor: colorScheme.primary.withOpacity(0.25),
        ),
      ),
      home: const HomeView(),
    );
  }
}
