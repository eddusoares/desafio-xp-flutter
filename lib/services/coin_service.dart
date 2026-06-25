import 'dart:convert';

import 'package:desafio_xp/models/coin_model.dart';
import 'package:http/http.dart' as http;

class CoinService {
  static const String _baseUrl = 'https://api.coinpaprika.com/v1';

  Future<List<CoinModel>> getCoins() async {
    final response = await http.get(Uri.parse('$_baseUrl/tickers?limit=10'));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => CoinModel.fromJson(json)).toList();
    } else {
      throw Exception('Erro ao buscar criptomoedas ${response.statusCode}');
    }
  }
}
