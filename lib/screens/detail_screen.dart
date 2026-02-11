import 'package:flutter/material.dart';
import '../models/crypto_currency.dart';
import '../widgets/price_chart.dart';
import 'package:intl/intl.dart';

class DetailScreen extends StatelessWidget {
  final CryptoCurrency coin;

  const DetailScreen({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(coin.name),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(coin.image),
                    radius: 30,
                    backgroundColor: Colors.transparent,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    coin.symbol.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        coin.formattedPrice,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        coin.formattedPriceChange,
                        style: TextStyle(
                          fontSize: 18,
                          color: coin.priceChangePercentage24h >= 0
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 30),
              SizedBox(
                height: 250,
                width: double.infinity,
                child: PriceChart(
                  prices: coin.sparklineIn7d,
                  isPositive: coin.priceChangePercentage24h >= 0,
                ),
              ),
              const SizedBox(height: 30),
              _buildDetailRow('Market Cap', coin.formattedMarketCap),
              _buildDetailRow('Rank', '#${coin.marketCapRank}'),
              _buildDetailRow('High 24h',
                  NumberFormat.currency(symbol: '\$').format(coin.high24h)),
              _buildDetailRow('Low 24h',
                  NumberFormat.currency(symbol: '\$').format(coin.low24h)),
              _buildDetailRow('All Time High',
                  NumberFormat.currency(symbol: '\$').format(coin.ath)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
