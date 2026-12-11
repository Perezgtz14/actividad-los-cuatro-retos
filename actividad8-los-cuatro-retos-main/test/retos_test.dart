import 'package:actividad8_los_cuatro_retos/retos/reto2_gatos.dart';
import 'package:actividad8_los_cuatro_retos/servicios/servicio_clima.dart';
import 'package:actividad8_los_cuatro_retos/servicios/servicio_cripto.dart';
import 'package:actividad8_los_cuatro_retos/servicios/servicio_peliculas.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Reto 1: lee una película del JSON de TMDB', () {
    final p = Pelicula.desdeJson({
      'title': 'Coco',
      'overview': 'Miguel sueña con ser músico',
      'poster_path': '/abc.jpg',
      'vote_average': 8.2,
    });
    expect(p.titulo, 'Coco');
    expect(p.urlPoster, 'https://image.tmdb.org/t/p/w500/abc.jpg');
  });

  test('Reto 2: la URL de Cataas lleva el texto del usuario', () {
    expect(urlGato('Hola mundo'), startsWith('https://cataas.com/cat/says/Hola%20mundo?'));
    expect(urlGato(''), startsWith('https://cataas.com/cat?'));
  });

  test('Reto 3: lee el clima del JSON de OpenWeatherMap', () {
    final c = Clima.desdeJson({
      'name': 'Dolores Hidalgo',
      'main': {'temp': 22.4, 'feels_like': 21, 'humidity': 40},
      'weather': [
        {'description': 'cielo claro', 'icon': '01d'}
      ],
    });
    expect(c.ciudad, 'Dolores Hidalgo');
    expect(c.temperatura.round(), 22);
  });

  test('Reto 4: calcula cuántas criptos compras', () {
    expect(cuantasCompras(100, 50000), 0.002);
    expect(cuantasCompras(100, 0), 0);
  });
}
