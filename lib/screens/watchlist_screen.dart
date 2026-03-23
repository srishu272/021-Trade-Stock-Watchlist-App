import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/watchlist/watchlist_bloc.dart';
import '../models/stock.dart';
import '../sample_data/sample_data.dart';
import 'edit_watchlist_screen.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        if (state is WatchlistInitial || state is WatchlistLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is WatchlistError) {
          return Scaffold(
            body: Center(child: Text(state.message)),
          );
        }

        if (state is WatchlistEditMode) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: SizedBox.shrink(),
          );
        }

        final ready = state as WatchlistReady;

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
                // Market index bar
                Container(
                  color: const Color(0xFFF7F7F7),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: SampleData.marketIndices.map((index) {
                              final color = index.isPositive
                                  ? const Color(0xFF00A86B)
                                  : const Color(0xFFE03131);
                              return Padding(
                                padding: const EdgeInsets.only(right: 24),
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      index.name,
                                      style: const TextStyle(
                                        fontSize: 10,
                                        color: Color(0xFF6B6B6B),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        Text(
                                          _formatPrice(index.value),
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF1A1A1A),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          '${index.isPositive ? '+' : ''}${index.change.toStringAsFixed(2)} '
                                              '(${index.isPositive ? '+' : ''}${index.changePercent.toStringAsFixed(2)}%)',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: color,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: Color(0xFF9E9E9E),
                      ),
                    ],
                  ),
                ),

                // Search bar
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (query) {
                      context.read<WatchlistBloc>().add(
                        WatchlistSearchQueryChanged(query: query),
                      );
                    },
                    style: const TextStyle(
                        fontSize: 14, color: Color(0xFF1A1A1A)),
                    decoration: InputDecoration(
                      hintText: 'Search for instruments',
                      hintStyle: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF9E9E9E),
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        size: 20,
                        color: Color(0xFF9E9E9E),
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF5F5F5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(
                          color: Color(0xFF1A1A1A),
                          width: 1,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      isDense: true,
                    ),
                  ),
                ),

                // Watchlist tabs
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: ready.watchlists.map((wl) {
                      final isActive = wl.id == ready.activeWatchlistId;
                      return GestureDetector(
                        onTap: () => context.read<WatchlistBloc>().add(
                          WatchlistTabChanged(watchlistId: wl.id),
                        ),
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                wl.name,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: isActive
                                      ? const Color(0xFF1A1A1A)
                                      : const Color(0xFF9E9E9E),
                                  fontWeight: isActive
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              ),
                              const SizedBox(height: 6),
                              AnimatedContainer(
                                duration:
                                const Duration(milliseconds: 200),
                                height: 2,
                                width: isActive ? 60 : 0,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1A1A1A),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 10),

                // Sort by chip
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                                top: Radius.circular(16)),
                          ),
                          builder: (_) {
                            return SafeArea(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const SizedBox(height: 16),
                                  const Text(
                                    'Sort by',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Divider(height: 0.5),
                                  ...[
                                    'Default order',
                                    'Name (A–Z)',
                                    'Name (Z–A)',
                                    'Price (High–Low)',
                                    'Price (Low–High)',
                                    '% Change (High–Low)',
                                  ].map(
                                        (opt) => ListTile(
                                      title: Text(
                                        opt,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Color(0xFF1A1A1A),
                                        ),
                                      ),
                                      onTap: () =>
                                          Navigator.pop(context),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F0F0),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.sort,
                                size: 16, color: Color(0xFF1A1A1A)),
                            SizedBox(width: 6),
                            Text(
                              'Sort by',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF1A1A1A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),
                const Divider(height: 0.5),

                // Stock list
                Expanded(
                  child: ready.filteredStocks.isEmpty
                      ? const Center(
                    child: Text(
                      'No instruments found',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B6B6B),
                      ),
                    ),
                  )
                      : ListView.separated(
                    itemCount: ready.filteredStocks.length,
                    separatorBuilder: (_, __) => const Divider(
                        height: 0.5, indent: 16, endIndent: 16),
                    itemBuilder: (context, index) {
                      return _buildStockTile(
                          context, ready.filteredStocks[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              context.read<WatchlistBloc>().add(
                WatchlistEditModeEntered(
                    watchlistId: ready.activeWatchlistId),
              );
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: context.read<WatchlistBloc>(),
                    child: EditWatchlistScreen(
                      watchlistId: ready.activeWatchlistId,
                    ),
                  ),
                ),
              );
            },
            backgroundColor: const Color(0xFF1A1A1A),
            foregroundColor: Colors.white,
            elevation: 2,
            icon: const Icon(Icons.edit_outlined, size: 18),
            label: const Text(
              'Edit',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStockTile(BuildContext context, Stock stock) {
    final changeColor = stock.isPositive
        ? const Color(0xFF00A86B)
        : const Color(0xFFE03131);
    return InkWell(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stock.symbol,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A1A),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _exchangeLabel(stock),
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF9E9E9E),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _formatPrice(stock.price),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${stock.isPositive ? '+' : ''}${stock.change.toStringAsFixed(2)} '
                      '(${stock.isPositive ? '+' : ''}${stock.changePercent.toStringAsFixed(2)}%)',
                  style: TextStyle(fontSize: 11, color: changeColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _exchangeLabel(Stock stock) {
    final parts = <String>[];
    if (stock.exchange.isNotEmpty) parts.add(stock.exchange);
    if (stock.segment.isNotEmpty) parts.add(stock.segment);
    return parts.join(' | ');
  }

  String _formatPrice(double value) {
    if (value >= 1000) {
      return value.toStringAsFixed(2).replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
            (m) => '${m[1]},',
      );
    }
    return value.toStringAsFixed(2);
  }
}