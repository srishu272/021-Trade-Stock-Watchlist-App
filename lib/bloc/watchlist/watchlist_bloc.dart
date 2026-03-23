import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/stock.dart';
import '../../models/watchlist.dart';
import '../../sample_data/sample_data.dart';

part 'watchlist_event.dart';
part 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(const WatchlistInitial()) {
    on<WatchlistLoaded>(_onLoaded);
    on<WatchlistTabChanged>(_onTabChanged);
    on<WatchlistEditModeEntered>(_onEditModeEntered);
    on<WatchlistEditModeCancelled>(_onEditModeCancelled);
    on<WatchlistStockReordered>(_onStockReordered);
    on<WatchlistStockDeleted>(_onStockDeleted);
    on<WatchlistSaved>(_onSaved);
    on<WatchlistRenamed>(_onRenamed);
    on<WatchlistSearchQueryChanged>(_onSearchQueryChanged);
  }

  void _onLoaded(
      WatchlistLoaded event,
      Emitter<WatchlistState> emit,
      ) {
    emit(const WatchlistLoading());
    emit(WatchlistReady(
      watchlists: SampleData.watchlists,
      activeWatchlistId: SampleData.watchlists.first.id,
    ));
  }

  void _onTabChanged(
      WatchlistTabChanged event,
      Emitter<WatchlistState> emit,
      ) {
    final current = state as WatchlistReady;
    emit(WatchlistReady(
      watchlists: current.watchlists,
      activeWatchlistId: event.watchlistId,
      searchQuery: '',
    ));
  }

  void _onEditModeEntered(
      WatchlistEditModeEntered event,
      Emitter<WatchlistState> emit,
      ) {
    final current = state as WatchlistReady;
    final wl = current.watchlists.firstWhere((w) => w.id == event.watchlistId);
    emit(WatchlistEditMode(
      watchlists: current.watchlists,
      editingWatchlistId: event.watchlistId,
      draftStocks: List<Stock>.from(wl.stocks),
      draftName: wl.name,
    ));
  }

  void _onEditModeCancelled(
      WatchlistEditModeCancelled event,
      Emitter<WatchlistState> emit,
      ) {
    final current = state as WatchlistEditMode;
    emit(WatchlistReady(
      watchlists: current.watchlists,
      activeWatchlistId: current.editingWatchlistId,
    ));
  }

  void _onStockReordered(
      WatchlistStockReordered event,
      Emitter<WatchlistState> emit,
      ) {
    final current = state as WatchlistEditMode;
    final draft = List<Stock>.from(current.draftStocks);
    int newIndex = event.newIndex;
    if (event.oldIndex < newIndex) newIndex--;
    final item = draft.removeAt(event.oldIndex);
    draft.insert(newIndex, item);
    emit(WatchlistEditMode(
      watchlists: current.watchlists,
      editingWatchlistId: current.editingWatchlistId,
      draftStocks: draft,
      draftName: current.draftName,
    ));
  }

  void _onStockDeleted(
      WatchlistStockDeleted event,
      Emitter<WatchlistState> emit,
      ) {
    final current = state as WatchlistEditMode;
    final draft = current.draftStocks
        .where((s) => s.id != event.stockId)
        .toList();
    emit(WatchlistEditMode(
      watchlists: current.watchlists,
      editingWatchlistId: current.editingWatchlistId,
      draftStocks: draft,
      draftName: current.draftName,
    ));
  }

  void _onSaved(
      WatchlistSaved event,
      Emitter<WatchlistState> emit,
      ) {
    final current = state as WatchlistEditMode;
    final updatedWatchlists = current.watchlists.map((w) {
      if (w.id == event.watchlistId) {
        return Watchlist(
          id: w.id,
          name: current.draftName,
          stocks: current.draftStocks,
        );
      }
      return w;
    }).toList();
    emit(WatchlistReady(
      watchlists: updatedWatchlists,
      activeWatchlistId: event.watchlistId,
    ));
  }

  void _onRenamed(
      WatchlistRenamed event,
      Emitter<WatchlistState> emit,
      ) {
    final current = state as WatchlistEditMode;
    emit(WatchlistEditMode(
      watchlists: current.watchlists,
      editingWatchlistId: current.editingWatchlistId,
      draftStocks: current.draftStocks,
      draftName: event.newName,
    ));
  }

  void _onSearchQueryChanged(
      WatchlistSearchQueryChanged event,
      Emitter<WatchlistState> emit,
      ) {
    final current = state as WatchlistReady;
    emit(WatchlistReady(
      watchlists: current.watchlists,
      activeWatchlistId: current.activeWatchlistId,
      searchQuery: event.query,
    ));
  }
}