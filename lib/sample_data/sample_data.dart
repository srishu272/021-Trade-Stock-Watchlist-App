import '../models/market_index.dart';
import '../models/stock.dart';
import '../models/watchlist.dart';

class SampleData {

  static List<MarketIndex> get marketIndices => const [
    MarketIndex(
      name: 'SENSEX 18TH SEP B...',
      value: 1225.55,
      change: 44.50,
      changePercent: 13.3,
    ),
    MarketIndex(
      name: 'NIFTY BANK',
      value: 54172.85,
      change: 14.05,
      changePercent: 0.03,
    ),
  ];

  static List<Watchlist> get watchlists => [
    Watchlist(
      id: 'wl_1',
      name: 'Watchlist 1',
      stocks: _watchlist1Stocks,
    ),
    Watchlist(
      id: 'wl_5',
      name: 'Watchlist 5',
      stocks: _watchlist5Stocks,
    ),
    Watchlist(
      id: 'wl_6',
      name: 'Watchlist 6',
      stocks: _watchlist6Stocks,
    ),
  ];

  static List<Stock> get _watchlist1Stocks => const [
    Stock(
      id: 's_reliance',
      symbol: 'RELIANCE',
      companyName: 'Reliance Industries',
      price: 1374.00,
      change: -4.00,
      changePercent: -0.34,
      exchange: 'NSE',
      segment: 'EQ',
    ),
    Stock(
      id: 's_hdfcbank',
      symbol: 'HDFCBANK',
      companyName: 'HDFC Bank Ltd',
      price: 966.85,
      change: 0.35,
      changePercent: 0.39,
      exchange: 'NSE',
      segment: 'EQ',
    ),
    Stock(
      id: 's_asianpaint',
      symbol: 'ASIANPAINT',
      companyName: 'Asian Paints Ltd',
      price: 2537.40,
      change: 5.50,
      changePercent: 0.75,
      exchange: 'NSE',
      segment: 'EQ',
    ),
    Stock(
      id: 's_niftyit',
      symbol: 'Nifty IT',
      companyName: 'Nifty IT Index',
      price: 35187.55,
      change: 827.11,
      changePercent: 2.50,
      exchange: 'IDX',
      segment: '',
    ),
    Stock(
      id: 's_rel_sep_1880_ce',
      symbol: 'RELIANCE SEP 1880 CE',
      companyName: 'Reliance Sep 1880 Call',
      price: 0.00,
      change: 0.00,
      changePercent: 0.00,
      exchange: 'NSE',
      segment: 'Monthly',
    ),
    Stock(
      id: 's_rel_sep_1370_pe',
      symbol: 'RELIANCE SEP 1370 PE',
      companyName: 'Reliance Sep 1370 Put',
      price: 19.20,
      change: -1.30,
      changePercent: -1.40,
      exchange: 'NSE',
      segment: 'Monthly',
    ),
    Stock(
      id: 's_mrf_nse',
      symbol: 'MRF',
      companyName: 'MRF Ltd',
      price: 147625.00,
      change: 560.70,
      changePercent: 0.37,
      exchange: 'NSE',
      segment: 'EQ',
    ),
    Stock(
      id: 's_mrf_bse',
      symbol: 'MRF',
      companyName: 'MRF Ltd',
      price: 147439.45,
      change: 453.80,
      changePercent: 0.32,
      exchange: 'BSE',
      segment: 'EQ',
    ),
  ];

  static List<Stock> get _watchlist5Stocks => const [
    Stock(
      id: 's5_tcs',
      symbol: 'TCS',
      companyName: 'Tata Consultancy Services',
      price: 4210.50,
      change: 32.15,
      changePercent: 0.77,
      exchange: 'NSE',
      segment: 'EQ',
    ),
    Stock(
      id: 's5_infy',
      symbol: 'INFY',
      companyName: 'Infosys Ltd',
      price: 1875.30,
      change: -12.45,
      changePercent: -0.66,
      exchange: 'NSE',
      segment: 'EQ',
    ),
    Stock(
      id: 's5_wipro',
      symbol: 'WIPRO',
      companyName: 'Wipro Ltd',
      price: 478.90,
      change: 5.20,
      changePercent: 1.10,
      exchange: 'NSE',
      segment: 'EQ',
    ),
  ];

  static List<Stock> get _watchlist6Stocks => const [
    Stock(
      id: 's6_tatasteel',
      symbol: 'TATASTEEL',
      companyName: 'Tata Steel Ltd',
      price: 152.30,
      change: -2.10,
      changePercent: -1.36,
      exchange: 'NSE',
      segment: 'EQ',
    ),
    Stock(
      id: 's6_bajfinance',
      symbol: 'BAJFINANCE',
      companyName: 'Bajaj Finance Ltd',
      price: 7845.60,
      change: 95.40,
      changePercent: 1.23,
      exchange: 'NSE',
      segment: 'EQ',
    ),
  ];
}