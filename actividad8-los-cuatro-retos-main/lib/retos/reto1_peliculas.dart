// Reto 1: El Recomendador de Películas del Fin de Semana (UI + API básica)
import 'package:flutter/material.dart';

import '../servicios/servicio_peliculas.dart';

class Reto1Peliculas extends StatefulWidget {
  const Reto1Peliculas({super.key});

  @override
  State<Reto1Peliculas> createState() => _Reto1PeliculasState();
}

class _Reto1PeliculasState extends State<Reto1Peliculas> {
  final _servicio = ServicioPeliculas();
  String _animo = generosPorAnimo.keys.first;
  Pelicula? _pelicula;
  bool _cargando = false;
  String? _error;

  Future<void> _buscar() async {
    setState(() {
      _cargando = true;
      _error = null;
    });
    try {
      final p = await _servicio.peliculaAlAzar(_animo);
      setState(() => _pelicula = p);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _cargando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reto 1 · Películas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('¿Cómo te sientes hoy?', style: TextStyle(fontSize: 18)),
          const SizedBox(height: 8),
          // Un chip por cada estado de ánimo.
          Wrap(
            spacing: 8,
            children: [
              for (final animo in generosPorAnimo.keys)
                ChoiceChip(
                  label: Text(animo),
                  selected: _animo == animo,
                  onSelected: (_) => setState(() => _animo = animo),
                ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _cargando ? null : _buscar,
            icon: const Icon(Icons.casino),
            label: const Text('Recomiéndame una película'),
          ),
          const SizedBox(height: 16),
          if (_cargando) const Center(child: CircularProgressIndicator()),
          if (_error != null)
            Text(_error!, style: const TextStyle(color: Colors.red)),
          if (_pelicula != null && !_cargando) _TarjetaPelicula(_pelicula!),
        ],
      ),
    );
  }
}

/// Tarjeta (Card) con el póster y los datos de la película.
class _TarjetaPelicula extends StatelessWidget {
  final Pelicula pelicula;
  const _TarjetaPelicula(this.pelicula);

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (pelicula.urlPoster != null)
            Image.network(pelicula.urlPoster!,
                height: 400, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pelicula.titulo,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                Text('⭐ ${pelicula.calificacion.toStringAsFixed(1)} / 10'),
                const SizedBox(height: 8),
                Text(pelicula.resumen.isEmpty
                    ? 'Sin descripción en español.'
                    : pelicula.resumen),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
