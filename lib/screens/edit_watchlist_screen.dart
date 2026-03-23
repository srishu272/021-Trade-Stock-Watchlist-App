import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/watchlist/watchlist_bloc.dart';

class EditWatchlistScreen extends StatefulWidget {
  final String watchlistId;

  const EditWatchlistScreen({super.key, required this.watchlistId});

  @override
  State<EditWatchlistScreen> createState() => _EditWatchlistScreenState();
}

class _EditWatchlistScreenState extends State<EditWatchlistScreen> {
  late TextEditingController _nameController;
  bool _isEditingName = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WatchlistBloc, WatchlistState>(
      listener: (context, state) {
        if (state is WatchlistReady) {
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        if (state is! WatchlistEditMode) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (_nameController.text != state.draftName) {
          _nameController.text = state.draftName;
        }

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back,
                  size: 22, color: Color(0xFF1A1A1A)),
              onPressed: () {
                context
                    .read<WatchlistBloc>()
                    .add(const WatchlistEditModeCancelled());
              },
            ),
            title: Text(
              'Edit ${state.draftName}',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
          body: Column(
            children: [
              // Name row
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    Expanded(
                      child: _isEditingName
                          ? TextField(
                        controller: _nameController,
                        autofocus: true,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF1A1A1A),
                        ),
                        onSubmitted: (val) {
                          final name = val.trim().isEmpty
                              ? state.draftName
                              : val.trim();
                          context.read<WatchlistBloc>().add(
                            WatchlistRenamed(
                              watchlistId: widget.watchlistId,
                              newName: name,
                            ),
                          );
                          setState(() => _isEditingName = false);
                        },
                        decoration: const InputDecoration(
                          border: UnderlineInputBorder(),
                          contentPadding: EdgeInsets.zero,
                          isDense: true,
                        ),
                      )
                          : Text(
                        state.draftName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(
                              () => _isEditingName = !_isEditingName),
                      child: Icon(
                        _isEditingName
                            ? Icons.check
                            : Icons.edit_outlined,
                        size: 18,
                        color: const Color(0xFF6B6B6B),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 0.5),

              // Reorderable list
              Expanded(
                child: ReorderableListView.builder(
                  itemCount: state.draftStocks.length,
                  onReorder: (oldIndex, newIndex) {
                    context.read<WatchlistBloc>().add(
                      WatchlistStockReordered(
                        watchlistId: widget.watchlistId,
                        oldIndex: oldIndex,
                        newIndex: newIndex,
                      ),
                    );
                  },
                  proxyDecorator: (child, index, animation) => Material(
                    elevation: 4,
                    shadowColor: Colors.black26,
                    borderRadius: BorderRadius.circular(8),
                    child: child,
                  ),
                  itemBuilder: (context, index) {
                    final stock = state.draftStocks[index];
                    return Column(
                      key: ValueKey(stock.id),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          child: Row(
                            children: [
                              ReorderableDragStartListener(
                                index: index,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: List.generate(
                                    3,
                                        (_) => Padding(
                                      padding:
                                      const EdgeInsets.symmetric(
                                          vertical: 2),
                                      child: Container(
                                        width: 18,
                                        height: 1.5,
                                        decoration: BoxDecoration(
                                          color:
                                          const Color(0xFF9E9E9E),
                                          borderRadius:
                                          BorderRadius.circular(1),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  stock.symbol,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF1A1A1A),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  context.read<WatchlistBloc>().add(
                                    WatchlistStockDeleted(
                                      watchlistId: widget.watchlistId,
                                      stockId: stock.id,
                                    ),
                                  );
                                },
                                behavior: HitTestBehavior.opaque,
                                child: const Padding(
                                  padding: EdgeInsets.all(4),
                                  child: Icon(
                                    Icons.delete_outline,
                                    size: 20,
                                    color: Color(0xFF6B6B6B),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 0.5, indent: 16),
                      ],
                    );
                  },
                ),
              ),

              // Bottom buttons
              SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Divider(height: 0.5),
                    const SizedBox(height: 12),
                    Padding(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 16),
                      child: OutlinedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Manage all watchlists'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF1A1A1A),
                          side: const BorderSide(
                              color: Color(0xFFE8E8E8), width: 1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          minimumSize: const Size(double.infinity, 48),
                        ),
                        child: const Text(
                          'Edit other watchlists',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 16),
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<WatchlistBloc>().add(
                            WatchlistSaved(
                                watchlistId: widget.watchlistId),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A1A1A),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          minimumSize: const Size(double.infinity, 52),
                        ),
                        child: const Text(
                          'Save Watchlist',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}