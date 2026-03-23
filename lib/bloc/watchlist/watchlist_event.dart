part of 'watchlist_bloc.dart';

abstract class WatchlistEvent {
  const WatchlistEvent();
}

class WatchlistLoaded extends WatchlistEvent {
  const WatchlistLoaded();
}

class WatchlistTabChanged extends WatchlistEvent {
  final String watchlistId;
  const WatchlistTabChanged({required this.watchlistId});
}

class WatchlistStockReordered extends WatchlistEvent {
  final String watchlistId;
  final int oldIndex;
  final int newIndex;
  const WatchlistStockReordered({
    required this.watchlistId,
    required this.oldIndex,
    required this.newIndex,
  });
}

class WatchlistEditModeEntered extends WatchlistEvent {
  final String watchlistId;
  const WatchlistEditModeEntered({required this.watchlistId});
}

class WatchlistEditModeCancelled extends WatchlistEvent {
  const WatchlistEditModeCancelled();
}

class WatchlistStockDeleted extends WatchlistEvent {
  final String watchlistId;
  final String stockId;
  const WatchlistStockDeleted({
    required this.watchlistId,
    required this.stockId,
  });
}

class WatchlistSaved extends WatchlistEvent {
  final String watchlistId;
  const WatchlistSaved({required this.watchlistId});
}

class WatchlistRenamed extends WatchlistEvent {
  final String watchlistId;
  final String newName;
  const WatchlistRenamed({
    required this.watchlistId,
    required this.newName,
  });
}

class WatchlistSearchQueryChanged extends WatchlistEvent {
  final String query;
  const WatchlistSearchQueryChanged({required this.query});
}