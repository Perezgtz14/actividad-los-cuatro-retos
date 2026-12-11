// Reto 4: El Convertidor de Criptomonedas "En Tiempo Real" (CoinGecko)
import 'package:flutter/material.dart';

import '../servicios/servicio_cripto.dart';

class Reto4Cripto extends StatefulWidget {
  const Reto4Cripto({super.key});

  @override
  State<Reto4Cripto> createState() => _Reto4CriptoState();
}

class _Reto4CriptoState extends State<Reto4Cripto> {
  final _servicio = ServicioCripto();
  final _monto = TextEditingController(text: '100');
  late Future<Map<String, double>> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = _servicio.precios();
  }

  void _refrescar() => setState(() => _futuro = _servicio.precios());

  @override
  void dispose() {
    _monto.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // double.tryParse: si el texto no es número, usamos 0.
    final dolares = double.tryParse(_monto.text) ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reto 4 · Cripto'),
        actions: [
          IconButton(onPressed: _refrescar, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _monto,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Monto en dólares (USD)',
                prefixText: '\$ ',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}), // recalcula al escribir
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<Map<String, double>>(
                future: _futuro,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(
                        child: Text('${snapshot.error}',
                            style: const TextStyle(color: Colors.red)));
                  }
                  final precios = snapshot.data!;
                  return ListView(
                    children: [
                      for (final id in criptos.keys)
                        Card(
                          child: ListTile(
                            leading: const Icon(Icons.currency_bitcoin),
                            title: Text(criptos[id]!),
                            subtitle: Text(
                                'Precio: \$${precios[id]!.toStringAsFixed(2)} USD'),
                            trailing: Text(
                              cuantasCompras(dolares, precios[id]!)
                                  .toStringAsFixed(6),
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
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
