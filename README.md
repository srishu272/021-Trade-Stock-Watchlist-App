# 021 Trade — Stock Watchlist App

A Flutter application built as part of a technical assignment for 021 Trade. The app replicates a stock watchlist UI with drag-to-reorder functionality using the BLoC architecture pattern.

---

## Features

- View stocks across multiple watchlists
- Switch between watchlists using tabs
- Search/filter stocks by name or symbol
- Edit watchlist — drag to reorder stocks
- Delete stocks from a watchlist
- Rename a watchlist
- Save or discard changes

---

## Tech Stack

- **Flutter** — UI framework
- **flutter_bloc** — BLoC state management

---

## Project Structure
```
lib/
├── main.dart                          # App entry point
│
├── bloc/
│   └── watchlist/
│       ├── watchlist_bloc.dart        # Bloc class + part directives
│       ├── watchlist_event.dart       # All events
│       └── watchlist_state.dart      # All states
│
├── models/
│   ├── stock.dart                     # Stock data class
│   ├── watchlist.dart                 # Watchlist data class
│   └── market_index.dart             # MarketIndex data class
│
├── sample_data/
│   └── sample_data.dart              # Hardcoded sample stocks and watchlists
│
└── screens/
    ├── home_screen.dart              # Root scaffold with bottom nav
    ├── watchlist_screen.dart         # Main watchlist view
    └── edit_watchlist_screen.dart    # Drag-to-reorder edit view
```

---

## Architecture — BLoC Pattern

The app follows the BLoC (Business Logic Component) pattern using the `flutter_bloc` package. All business logic lives inside `WatchlistBloc`. The UI only dispatches events and rebuilds based on emitted states.
```
User Action
    │
    ▼
WatchlistEvent  ──►  WatchlistBloc  ──►  WatchlistState
                                               │
                                               ▼
                                        UI rebuilds via
                                        BlocBuilder /
                                        BlocConsumer
```

### Events

| Event | Description |
|---|---|
| `WatchlistLoaded` | Fired on app startup to load sample data |
| `WatchlistTabChanged` | User switches to a different watchlist tab |
| `WatchlistEditModeEntered` | User taps the Edit button |
| `WatchlistEditModeCancelled` | User taps back without saving |
| `WatchlistStockReordered` | User drags a stock to a new position |
| `WatchlistStockDeleted` | User taps the delete icon |
| `WatchlistSaved` | User taps Save Watchlist |
| `WatchlistRenamed` | User edits the watchlist name |
| `WatchlistSearchQueryChanged` | User types in the search bar |

### States

| State | Description |
|---|---|
| `WatchlistInitial` | Default state before data loads |
| `WatchlistLoading` | Data is being loaded |
| `WatchlistReady` | Normal viewing mode with watchlist data |
| `WatchlistEditMode` | Edit mode with a draft copy of the stock list |
| `WatchlistError` | Something went wrong |

---

## Key Design Decisions

### Immutable draft in WatchlistEditMode

When the user enters edit mode, a copy of the active watchlist's stock list is stored as `draftStocks` inside `WatchlistEditMode`. All reorder and delete operations mutate only this draft. The original data in `WatchlistReady` remains untouched until the user taps Save. If the user taps back, the bloc simply re-emits `WatchlistReady` with the original unchanged data — discard is free.

### No packages beyond flutter_bloc

The app deliberately avoids packages like `equatable` and `reorderables`. Models are plain Dart classes. The reorder list uses Flutter's built-in `ReorderableListView` with `buildDefaultDragHandles: false` and `ReorderableDragStartListener` for precise drag handle control.

### newIndex adjustment in reorder

Flutter's `ReorderableListView` reports `newIndex` after the dragged item has been conceptually removed from the list. This means moving an item downward requires subtracting 1 from `newIndex`. This adjustment is handled inside the bloc:
```dart
if (event.oldIndex < event.newIndex) newIndex--;
final item = draft.removeAt(event.oldIndex);
draft.insert(newIndex, item);
```

### BlocProvider.value for navigation

When navigating to `EditWatchlistScreen`, the app uses `BlocProvider.value` to pass the existing `WatchlistBloc` instance to the new route. This ensures the same bloc instance is shared across both screens so edit-mode state is not lost during the push transition.

### WatchlistEditMode guard in WatchlistScreen

Since `WatchlistScreen` and `EditWatchlistScreen` share the same bloc, when the bloc emits `WatchlistEditMode`, the `WatchlistScreen` BlocBuilder also receives it. A guard check at the top of the builder returns a blank scaffold in that case, preventing a type cast error.

---

## Sample Data

The sample data in `sample_data/sample_data.dart` mirrors the stocks shown in the assignment UI exactly:

- **Watchlist 1** — RELIANCE, HDFCBANK, ASIANPAINT, Nifty IT, RELIANCE SEP 1880 CE, RELIANCE SEP 1370 PE, MRF (NSE), MRF (BSE)
- **Watchlist 5** — TCS, INFY, WIPRO
- **Watchlist 6** — TATASTEEL, BAJFINANCE



## BLoC Implementation Checklist

- [x] `Bloc` subclass with typed `<Event, State>` generics
- [x] Abstract base `WatchlistEvent` class
- [x] Abstract base `WatchlistState` class
- [x] `on<EventType>(handler)` registration for every event
- [x] `Emitter<State>` used correctly inside every handler
- [x] `BlocProvider` at root in `main.dart`
- [x] `BlocProvider.value` for passing bloc across navigation
- [x] `BlocBuilder` for pure UI rebuilds
- [x] `BlocConsumer` where both rebuild and side-effect are needed
- [x] No business logic in the UI layer