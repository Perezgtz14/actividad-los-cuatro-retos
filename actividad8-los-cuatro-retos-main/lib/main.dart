// ============================================================
// Actividad 8: Los Cuatro Retos
// Alumna: Daniela · Profesor: Barrientos
// ============================================================
import 'package:flutter/material.dart';

import 'retos/reto1_peliculas.dart';
import 'retos/reto2_gatos.dart';
import 'retos/reto3_clima.dart';
import 'retos/reto4_cripto.dart';

void main() => runApp(const MiApp());

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Los Cuatro Retos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      home: const PantallaMenu(),
    );
  }
}

/// Menú principal: una tarjeta por cada reto.
class PantallaMenu extends StatelessWidget {
  const PantallaMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final retos = <(String, String, IconData, Widget)>[
      ('Reto 1', 'Recomendador de películas', Icons.movie, const Reto1Peliculas()),
      ('Reto 2', 'Memes de gatos', Icons.pets, const Reto2Gatos()),
      ('Reto 3', 'Clima minimalista', Icons.wb_sunny, const Reto3Clima()),
      ('Reto 4', 'Convertidor de cripto', Icons.currency_bitcoin, const Reto4Cripto()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Los Cuatro Retos')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final (numero, nombre, icono, pantalla) in retos)
            Card(
              child: ListTile(
                leading: CircleAvatar(child: Icon(icono)),
                title: Text(numero),
                subtitle: Text(nombre),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => pantalla),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
