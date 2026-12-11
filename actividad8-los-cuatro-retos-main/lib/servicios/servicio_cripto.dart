import 'dart:convert';

import 'package:http/http.dart' as http;

/// Las 3 criptomonedas del reto (id de CoinGecko → nombre bonito).
const Map<String, String> criptos = {
  'bitcoin': 'Bitcoin (BTC)',
  'ethereum': 'Ethereum (ETH)',
  'solana': 'Solana (SOL)',
};

/// Cuántas monedas compras con cierta cantidad de dólares.
double cuantasCompras(double dolares, double precio) {
  if (precio <= 0) return 0;
  return dolares / precio;
}

/// Servicio que pide los precios a CoinGecko (no necesita API key).
class ServicioCripto {
  /// Regresa un mapa como {'bitcoin': 97000.0, 'ethereum': 3500.0, ...}
  Future<Map<String, double>> precios() async {
    final ids = criptos.keys.join(',');
    final url = Uri.parse('https://api.coingecko.com/api/v3/simple/price'
        '?ids=$ids&vs_currencies=usd');
    final respuesta = await http.get(url);
    if (respuesta.statusCode != 200) {
      throw Exception('Error ${respuesta.statusCode} al consultar CoinGecko');
    }
    final datos = jsonDecode(respuesta.body) as Map<String, dynamic>;
    return {
      for (final id in criptos.keys) id: (datos[id]['usd'] as num).toDouble(),
    };
  }
}
