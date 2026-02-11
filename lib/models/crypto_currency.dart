import 'package:intl/intl.dart';

class CryptoCurrency {
  final String id;
  final String symbol;
  final String name;
  final String image;
  final double currentPrice;
  final double marketCap;
  final int marketCapRank;
  final double high24h;
  final double low24h;
  final double priceChange24h;
  final double priceChangePercentage24h;
  final double ath;
  final double athChangePercentage;
  final String athDate;
  final List<double> sparklineIn7d;

  CryptoCurrency({
    required this.id,
    required this.symbol,
    required this.name,
    required this.image,
    required this.currentPrice,
    required this.marketCap,
    required this.marketCapRank,
    required this.high24h,
    required this.low24h,
    required this.priceChange24h,
    required this.priceChangePercentage24h,
    required this.ath,
    required this.athChangePercentage,
    required this.athDate,
    required this.sparklineIn7d,
  });

  factory CryptoCurrency.fromJson(Map<String, dynamic> json) {
    return CryptoCurrency(
      id: json['id'],
      symbol: json['symbol'],
      name: json['name'],
      image: json['image'],
      currentPrice: (json['current_price'] as num?)?.toDouble() ?? 0.0,
      marketCap: (json['market_cap'] as num?)?.toDouble() ?? 0.0,
      marketCapRank: json['market_cap_rank'] ?? 0,
      high24h: (json['high_24h'] as num?)?.toDouble() ?? 0.0,
      low24h: (json['low_24h'] as num?)?.toDouble() ?? 0.0,
      priceChange24h: (json['price_change_24h'] as num?)?.toDouble() ?? 0.0,
      priceChangePercentage24h:
          (json['price_change_percentage_24h'] as num?)?.toDouble() ?? 0.0,
      ath: (json['ath'] as num?)?.toDouble() ?? 0.0,
      athChangePercentage:
          (json['ath_change_percentage'] as num?)?.toDouble() ?? 0.0,
      athDate: json['ath_date'] ?? '',
      sparklineIn7d: (json['sparkline_in_7d'] != null &&
              json['sparkline_in_7d']['price'] != null)
          ? (json['sparkline_in_7d']['price'] as List<dynamic>)
              .map((e) => (e as num).toDouble())
              .toList()
          : [],
    );
  }

  String get formattedPrice {
    return NumberFormat.currency(locale: 'en_US', symbol: '\$')
        .format(currentPrice);
  }

  String get formattedMarketCap {
    return NumberFormat.compactCurrency(locale: 'en_US', symbol: '\$')
        .format(marketCap);
  }

  String get formattedPriceChange {
    return '${priceChangePercentage24h.toStringAsFixed(2)}%';
  }
}
