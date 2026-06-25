class CoinModel {
  final String id;
  final String name;
  final String symbol;
  final double price;
  final double percentChange24h;

  const CoinModel({
    required this.id,
    required this.name,
    required this.symbol,
    required this.price,
    required this.percentChange24h,
  });

  factory CoinModel.fromJson(Map<String, dynamic> json) {
    return CoinModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      symbol: json['symbol'] ?? '',
      price: (json['quotes']?['USD']?['price'] as num?)?.toDouble() ?? 0.0,
      percentChange24h:
          (json['quotes']?['USD']?['percent_change_24h'] as num?)?.toDouble() ??
          0.0,
    );
  }
}
