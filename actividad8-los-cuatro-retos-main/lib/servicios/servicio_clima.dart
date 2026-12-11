import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_keys.dart';

/// Datos del clima que vamos a mostrar.
class Clima {
  final String ciudad;
  final double temperatura;
  final double sensacion;
  final int humedad;
  final String descripcion;
  final String icono;

  Clima({
    required this.ciudad,
    required this.temperatura,
    required this.sensacion,
    required this.humedad,
    required this.descripcion,
    required this.icono,
  });

  /// Convierte el JSON de OpenWeatherMap en un objeto Clima.
  factory Clima.desdeJson(Map<String, dynamic> json) => Clima(
        ciudad: json['name'],
        temperatura: (json['main']['temp'] as num).toDouble(),
        sensacion: (json['main']['feels_like'] as num).toDouble(),
        humedad: json['main']['humidity'],
        descripcion: json['weather'][0]['description'],
        icono: json['weather'][0]['icon'],
      );

  String get urlIcono => 'https://openweathermap.org/img/wn/$icono@4x.png';
}

/// Servicio que consulta el clima actual en OpenWeatherMap.
class ServicioClima {
  Future<Clima> climaDe(String ciudad) async {
    final url = Uri.parse('https://api.openweathermap.org/data/2.5/weather'
        '?q=${Uri.encodeComponent(ciudad)}&units=metric&lang=es'
        '&appid=$openWeatherApiKey');
    final respuesta = await http.get(url);
    if (respuesta.statusCode == 404) throw Exception('No encontré esa ciudad');
    if (respuesta.statusCode != 200) {
      throw Exception(
          'Error ${respuesta.statusCode}: revisa tu API key de OpenWeather');
    }
    return Clima.desdeJson(jsonDecode(respuesta.body));
  }
}
