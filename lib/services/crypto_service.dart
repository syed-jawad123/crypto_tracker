import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/crypto_currency.dart';

class CryptoService {
  static const String _baseUrl = 'https://api.coingecko.com/api/v3';

  Future<List<CryptoCurrency>> getTopCoins({int page = 1}) async {
    final url = Uri.parse(
        '$_baseUrl/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=50&page=$page&sparkline=true&price_change_percentage=24h');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((e) => CryptoCurrency.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load coins');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }
}
