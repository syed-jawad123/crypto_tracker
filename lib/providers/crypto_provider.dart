import 'package:flutter/material.dart';
import '../models/crypto_currency.dart';
import '../services/crypto_service.dart';

class CryptoProvider with ChangeNotifier {
  final CryptoService _cryptoService = CryptoService();
  List<CryptoCurrency> _coins = [];
  bool _isLoading = false;
  String? _error;

  List<CryptoCurrency> get coins => _coins;
  bool get isLoading => _isLoading;
  String? get error => _error;

  CryptoProvider() {
    fetchCoins();
  }

  Future<void> fetchCoins() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _coins = await _cryptoService.getTopCoins();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshCoins() async {
    await fetchCoins();
  }
}
