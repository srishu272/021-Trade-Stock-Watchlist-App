part of 'watchlist_bloc.dart';

abstract class WatchlistState {
  const WatchlistState();
}

class WatchlistInitial extends WatchlistState {
  const WatchlistInitial();
}

class WatchlistLoading extends WatchlistState {
  const WatchlistLoading();
}

class WatchlistReady extends WatchlistState {
  final List<Watchlist> watchlists;
  final String activeWatchlistId;
  final String searchQuery;

  const WatchlistReady({
    required this.watchlists,
    required this.activeWatchlistId,
    this.searchQuery = '',
  });

  Watchlist get activeWatchlist =>
      watchlists.firstWhere((w) => w.id == activeWatchlistId);

  List<Stock> get filteredStocks {
    if (searchQuery.isEmpty) return activeWatchlist.stocks;
    final q = searchQuery.toLowerCase();
    return activeWatchlist.stocks
        .where((s) =>
    s.symbol.toLowerCase().contains(q) ||
        s.companyName.toLowerCase().contains(q))
        .toList();
  }
}

class WatchlistEditMode extends WatchlistState {
  final List<Watchlist> watchlists;
  final String editingWatchlistId;
  final List<Stock> draftStocks;
  final String draftName;

  const WatchlistEditMode({
    required this.watchlists,
    required this.editingWatchlistId,
    required this.draftStocks,
    required this.draftName,
  });
}

class WatchlistError extends WatchlistState {
  final String message;
  const WatchlistError({required this.message});
}