// Reto 3: App del Clima "Minimalista" (OpenWeatherMap)
import 'package:flutter/material.dart';

import '../servicios/servicio_clima.dart';

class Reto3Clima extends StatefulWidget {
  const Reto3Clima({super.key});

  @override
  State<Reto3Clima> createState() => _Reto3ClimaState();
}

class _Reto3ClimaState extends State<Reto3Clima> {
  final _servicio = ServicioClima();
  final _ciudad = TextEditingController(text: 'Dolores Hidalgo,MX');
  late Future<Clima> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = _servicio.climaDe(_ciudad.text);
  }

  void _buscar() {
    setState(() => _futuro = _servicio.climaDe(_ciudad.text));
  }

  @override
  void dispose() {
    _ciudad.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reto 3 · Clima')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ciudad,
                    decoration: const InputDecoration(
                        labelText: 'Ciudad', border: OutlineInputBorder()),
                    onSubmitted: (_) => _buscar(),
                  ),
                ),
                IconButton(onPressed: _buscar, icon: const Icon(Icons.search)),
              ],
            ),
            const SizedBox(height: 24),
            // FutureBuilder dibuja según el estado: cargando, error o datos.
            Expanded(
              child: FutureBuilder<Clima>(
                future: _futuro,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(
                        child: Text('${snapshot.error}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.red)));
                  }
                  final c = snapshot.data!;
                  return Column(
                    children: [
                      Text(c.ciudad,
                          style: const TextStyle(
                              fontSize: 28, fontWeight: FontWeight.bold)),
                      Image.network(c.urlIcono, height: 120),
                      Text('${c.temperatura.round()}°C',
                          style: const TextStyle(fontSize: 64)),
                      Text(c.descripcion, style: const TextStyle(fontSize: 20)),
                      const SizedBox(height: 12),
                      Text('Sensación: ${c.sensacion.round()}°C   '
                          'Humedad: ${c.humedad}%'),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
