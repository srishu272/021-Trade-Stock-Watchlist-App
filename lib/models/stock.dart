class Stock {
  final String id;
  final String symbol;
  final String companyName;
  final double price;
  final double change;
  final double changePercent;
  final String exchange;
  final String segment;

  const Stock({
    required this.id,
    required this.symbol,
    required this.companyName,
    required this.price,
    required this.change,
    required this.changePercent,
    required this.exchange,
    required this.segment,
  });

  bool get isPositive => change >= 0;

  Stock copyWith({
    String? id,
    String? symbol,
    String? companyName,
    double? price,
    double? change,
    double? changePercent,
    String? exchange,
    String? segment,
  }) {
    return Stock(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      companyName: companyName ?? this.companyName,
      price: price ?? this.price,
      change: change ?? this.change,
      changePercent: changePercent ?? this.changePercent,
      exchange: exchange ?? this.exchange,
      segment: segment ?? this.segment,
    );
  }
}