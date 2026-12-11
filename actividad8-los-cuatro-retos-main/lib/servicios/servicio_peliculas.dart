import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;

import '../config/api_keys.dart';

/// Datos sencillos de una película.
class Pelicula {
  final String titulo;
  final String resumen;
  final String? poster; // ruta del póster en TMDB
  final double calificacion;

  Pelicula({
    required this.titulo,
    required this.resumen,
    required this.poster,
    required this.calificacion,
  });

  /// Convierte el JSON de TMDB en un objeto Pelicula.
  factory Pelicula.desdeJson(Map<String, dynamic> json) => Pelicula(
        titulo: json['title'] ?? 'Sin título',
        resumen: json['overview'] ?? '',
        poster: json['poster_path'],
        calificacion: (json['vote_average'] ?? 0).toDouble(),
      );

  String? get urlPoster =>
      poster == null ? null : 'https://image.tmdb.org/t/p/w500$poster';
}

/// Cada estado de ánimo se relaciona con un género de TMDB.
const Map<String, int> generosPorAnimo = {
  '😄 Feliz': 35, // Comedia
  '😢 Triste': 18, // Drama
  '😱 Con miedo': 27, // Terror
  '🤩 Aventurero': 12, // Aventura
  '❤️ Romántico': 10749, // Romance
};

/// Servicio que pide películas a la API de TMDB.
class ServicioPeliculas {
  final _azar = Random();

  /// Trae una película al azar del género que corresponde al ánimo.
  Future<Pelicula> peliculaAlAzar(String animo) async {
    final genero = generosPorAnimo[animo]!;
    final pagina = _azar.nextInt(5) + 1; // página 1 a 5 para variar
    final url = Uri.parse('https://api.themoviedb.org/3/discover/movie'
        '?api_key=$tmdbApiKey&language=es-MX&sort_by=popularity.desc'
        '&with_genres=$genero&page=$pagina');

    final respuesta = await http.get(url);
    if (respuesta.statusCode != 200) {
      throw Exception('Error ${respuesta.statusCode}: revisa tu API key de TMDB');
    }
    final datos = jsonDecode(respuesta.body) as Map<String, dynamic>;
    final lista = datos['results'] as List;
    if (lista.isEmpty) throw Exception('No se encontraron películas');
    return Pelicula.desdeJson(lista[_azar.nextInt(lista.length)]);
  }
}
