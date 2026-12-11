// Reto 2: El Generador de Memes de Gatos (API de Cataas)
import 'package:flutter/material.dart';

/// Arma la URL de Cataas con el texto que escribió el usuario.
/// Ejemplo: https://cataas.com/cat/says/Hola?fontSize=40&fontColor=white
String urlGato(String texto, {int recarga = 0}) {
  final base = texto.trim().isEmpty
      ? 'https://cataas.com/cat'
      : 'https://cataas.com/cat/says/${Uri.encodeComponent(texto.trim())}';
  // "recarga" cambia la URL para que Flutter no use la imagen guardada.
  return '$base?fontSize=40&fontColor=white&r=$recarga';
}

class Reto2Gatos extends StatefulWidget {
  const Reto2Gatos({super.key});

  @override
  State<Reto2Gatos> createState() => _Reto2GatosState();
}

class _Reto2GatosState extends State<Reto2Gatos> {
  final _texto = TextEditingController();
  String _url = urlGato('');

  void _generar() {
    setState(() => _url =
        urlGato(_texto.text, recarga: DateTime.now().millisecondsSinceEpoch));
  }

  @override
  void dispose() {
    _texto.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reto 2 · Memes de gatos')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _texto,
            decoration: const InputDecoration(
              labelText: 'Escribe la frase del meme',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) => _generar(),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _generar,
            icon: const Icon(Icons.pets),
            label: const Text('Generar meme'),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              _url,
              height: 350,
              fit: BoxFit.cover,
              // Mientras descarga, mostramos un indicador de carga.
              loadingBuilder: (context, child, progreso) => progreso == null
                  ? child
                  : const SizedBox(
                      height: 350,
                      child: Center(child: CircularProgressIndicator())),
              errorBuilder: (context, error, stack) =>
                  const Text('No se pudo cargar el gato 😿'),
            ),
          ),
          const SizedBox(height: 8),
          SelectableText(_url, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
